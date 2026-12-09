require 'digest'
require 'securerandom'

module SoundCloud
  module PKCE
    module_function

    def verifier
      SecureRandom.urlsafe_base64(32)
    end

    def challenge(verifier)
      [Digest::SHA256.digest(verifier)].pack('m0').tr('+/', '-_').delete('=')
    end
  end
end
