# Mail by Truly in the iPhone's Share sheet (2026-12-31): the ShareLink extension,
# made by the one script for it on the Mac that builds the app.
#
# OFF until the App Group is registered at Apple (developer.apple.com >
# Identifiers > App Groups) and turned on for both App IDs, com.trulysuite.email
# and com.trulysuite.email.ShareLink: before that the archive is refused, and no
# iPhone build of Mail could be made. Then set this to true.
GROUP_REGISTERED = false

if GROUP_REGISTERED
  require File.expand_path('../../../packages/truly_ui/share_extension/add_share_extension.rb', __dir__)

  add_share_extension(File.expand_path('..', __dir__), 'com.trulysuite.email',
                      group: 'group.com.trulysuite.email')
else
  puts 'Mail: no Share Extension yet, its App Group is not registered.'
end
