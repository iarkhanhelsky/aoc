require 'json'
require 'open3'

root = File.expand_path('..', __dir__)
sysroot, status = Open3.capture2(ENV.fetch('RUSTC', 'rustc'), '--print', 'sysroot', chdir: root)
abort 'Could not locate the Rust toolchain' unless status.success?

sysroot = sysroot.strip
sysroot_src = File.join(sysroot, 'lib/rustlib/src/rust/library')
abort 'Rust standard library sources are missing; run rustup component add rust-src' unless File.directory?(sysroot_src)

crates = Dir.glob('[0-9][0-9][0-9][0-9]/*/main.rs', base: root).sort.map do |path|
  {
    'display_name' => File.dirname(path).tr('/', '_'),
    'root_module' => path,
    'edition' => ENV.fetch('RUST_EDITION', '2021'),
    'deps' => []
  }
end

project = { 'sysroot' => sysroot, 'sysroot_src' => sysroot_src, 'crates' => crates }
path = File.join(root, 'rust-project.json')
contents = JSON.pretty_generate(project) + "\n"
File.write(path, contents) unless File.file?(path) && File.read(path) == contents
puts "Rust editor project: #{crates.length} programs"
