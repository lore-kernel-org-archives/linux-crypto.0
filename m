Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371498;
	b=BVZPDRfg9lbeDguMm/Yg80upmz1Z9PrQOKVzuwtLci+qEF4LjhoskUXY0pHa8D3RCVkF
	 w4o7n3wWkXxfaxHWkh+g4xgjhD5P8NtL8NGLseaA3/7iIW4hviYy8IatKoRLIZlXfZLIY
	 tLABXp9ZoSsKIbx6JoTvghN2Mlt9KqiqhDa8xFMB05sj8ObKQAj8kfgfFRRTwFjGCw1fb
	 3uaTf49seYmabj6xL0v6gQ298K66ktOgGTp03ukor+2ZWCmqPJ6Mp+hSIcidf/RP9spTE
	 YV7HMtbOkRuncUcYGvKqjg0YTNuCgsx6NLu4nmzExiXwRz5mop60q6uMZIyNd8HYnpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371498;
	h=DMARC-Filter:Received:Received:Message-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc;
	bh=2W59p7UI0jtUJ0lgHwIBbGXMzIVKkc+Bx6Bf5M5X3S0=;
	b=LpqpTbR8r08CRqa9OEXyoLmcFGzl5tVgLCAkyhWxsbNvZaPFUB0rVDKmMRJ0RPjDBsKx
	 c1BU4CyD25NJbaAMI8syaL02mcef9AvDz6Etf0P7R8fPBWMrDSffgkPRAEKfZXo4hSese
	 3Ip8a4XL3XY2Mxkm4/YtE7WT2tqReAL1534aeWf80+WJgzEFOv/W1XaCKk7QGADQCcdAR
	 3Rod//YbVd9XymaofPmQxCov3dOICU+PYmDdZkLfbtoMZ4wzgDevffV7PeKhKrM3TVS50
	 287J53V8MK7BI6DTHxKaVBNeu6Ua0JGc2VdJysvBM7SObv+UgC0q2wlO/2Wddcq5AQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC14606A31A;
	Sun, 27 Dec 2026 11:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 70EC410DF0;
	Sun, 27 Dec 2026 12:38:14 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 268C1603145B; Sun, 27 Dec 2026 12:38:14 +0100 (CET)
Message-Id: <cover.1798270512.git.lukas@wunner.de>
From: Lukas Wunner <lukas@wunner.de>
Date: Sun, 27 Dec 2026 12:35:00 +0100
Subject: [PATCH 0/2] X.509 length decoding improvements
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
To: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: David Howells <dhowells@redhat.com>, Ignat Korchagin <ignat@linux.win>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, Orjan Albriktsen <orjan.albriktsen@gmail.com>

Improve length decoding when parsing and loading X.509 certificates:

Support certificates with large Subject Key Identifier (fixing issues
on certain Lenovo products) and large certificates (to prepare for PQC).

Lukas Wunner (2):
  X.509: Support Subject Key Identifier larger than 127 bytes
  X.509: Support loading certificates larger than 65535 bytes

 crypto/asymmetric_keys/x509_cert_parser.c | 14 ++++++----
 crypto/asymmetric_keys/x509_loader.c      | 15 +++++------
 include/linux/asn1_decoder.h              |  3 +++
 lib/asn1_decoder.c                        | 45 +++++++++++++++++++++++++++++++
 4 files changed, 64 insertions(+), 13 deletions(-)

-- 
2.53.0

