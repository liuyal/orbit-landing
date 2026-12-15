// The file server is a separate container published on 8443, so build its URL from the current host.
document.getElementById('file-server').href =
  window.location.protocol + '//' + window.location.hostname + ':8443/files/';
