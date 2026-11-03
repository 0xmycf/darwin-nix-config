ObjC.import('Foundation');
ObjC.import('stdlib');

function run(argv) {
    const manager = $.NSFileManager.defaultManager;
    const cwd = ObjC.unwrap(manager.currentDirectoryPath);
    function report(message) {
        const data = $(message + '\n').dataUsingEncoding($.NSUTF8StringEncoding);
        $.NSFileHandle.fileHandleWithStandardError.writeData(data);
    }
    if (argv.length === 0) {
        report('Usage: mtt [--] PATH...');
        $.exit(2);
    }
    // Only a leading -- is special; all other arguments are literal paths.
    if (argv[0] === '--') argv.shift();
    if (argv.length === 0) {
        report('mtt: expected at least one path');
        $.exit(2);
    }
    let failed = false;
    argv.forEach(function (original) {
        try {
            // A trailing slash must not turn a symlink into its target.
            const path = original.replace(/\/+$/, '');
            const leaf = path.substring(path.lastIndexOf('/') + 1);
            if (!path || leaf === '.' || leaf === '..') {
                throw new Error("refusing empty paths, root, '.' or '..'; name the item explicitly");
            }
            const absolute = path[0] === '/' ? path : cwd + '/' + path;
            const url = $.NSURL.fileURLWithPath(absolute);
            const destination = Ref();
            // Reading NSError** through JXA crashed in testing. Use the
            // Boolean result and report the original operand on failure.
            if (!manager.trashItemAtURLResultingItemURLError(url, destination, null)) {
                throw new Error('macOS could not trash this item (check existence, permissions, and volume trash support)');
            }
        } catch (error) {
            report('mtt: ' + JSON.stringify(original) + ': ' + error.message);
            failed = true;
        }
    });
    $.exit(failed ? 1 : 0);
}
