Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371674;
	b=t3dOZtsfvxYF4iXGtddLPKJV/vmrkNPiVYJ9kljl/FPY+HReJ4hSS2YHeukaNy/jPx4E
	 rCrjzYr5OQO9InRy4ToBtTp3IwOtlQtm4BdRCPTyEQiyzflesIR6K5MYZUqaiaGujr3UD
	 WVutBTf2hgBn8x7PGjjmTJLweeop4zxJfEsoJhRcFfe1AhZcxmbcnx9Z2C0L9Ciii2aag
	 2C6sA3fZTbTubH6/EN3jvu/Y5AlFZXjfpqU0IA+SoDBsnGhXcwG/znp09Bwi0VBN+duXB
	 Rn/cAosGuyT7V5Rdo28EJ0PiQeMgnVVmDUHLMBvaomLJdBbSMoAIE5EmGLVI+3m7CgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371674;
	h=DMARC-Filter:Received:Received:Message-Id:In-Reply-To:References:
	 From:Date:Subject:To:Cc;
	bh=HlMU467uLG2mOtQCbaOx8YkRn8qqZRwX8YktInxRwXo=;
	b=k4NKbLR0Ye4v+0vc2ZkkWnu7OK8Df74sriEd5Xh+8irJmsdBxBaRDXaYzGhr5WBLsn5U
	 2NLHNsmHd6hRro6GNVPjYR0ZQfYOkM1U++vwd/YM+EHcL3CWPaItEQSSiqMiIg5R878tG
	 wyWKdS5O01YiTslHHGts9Ksbmluxr6r77ILMu29Kv9TzVIVqgjXn/Pf9o0cN/PougTOZ3
	 sAkKdpeFMQFVXei0DQ7T4uLDjEMwkbDju+ds+LrucpckJE0VKyYB7OwKgzT7Ttx+q0knu
	 KLMsnLJsP01/HxjaMYnL2Xakzs2KPJ4spdqm8vSSirTkEj9Ul+vFfiuK+JZaDJHam6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAE0606A32C;
	Sun, 27 Dec 2026 11:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 800A93AE;
	Sun, 27 Dec 2026 12:41:11 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 007B0603145B; Sun, 27 Dec 2026 12:41:10 +0100 (CET)
Message-Id: <4285cf28ebd2a5c9821f41c32116993b81f3cdf7.1798270512.git.lukas@wunner.de>
In-Reply-To: <cover.1798270512.git.lukas@wunner.de>
References: <cover.1798270512.git.lukas@wunner.de>
From: Lukas Wunner <lukas@wunner.de>
Date: Sun, 27 Dec 2026 12:35:02 +0100
Subject: [PATCH 2/2] X.509: Support loading certificates larger than 65535
 bytes
To: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: David Howells <dhowells@redhat.com>, Ignat Korchagin <ignat@linux.win>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, Orjan Albriktsen <orjan.albriktsen@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

x509_load_certificate_list() assumes that certificates never exceed
65535 bytes.  That limit can be breached by quantum-resistant algorithms
because of their huge signatures.

Support larger certificates by migrating to the new asn1_decode_length()
helper.

Signed-off-by: Lukas Wunner <lukas@wunner.de>
---
 crypto/asymmetric_keys/x509_loader.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/crypto/asymmetric_keys/x509_loader.c b/crypto/asymmetric_keys/x509_loader.c
index 373b510..9d75025 100644
--- a/crypto/asymmetric_keys/x509_loader.c
+++ b/crypto/asymmetric_keys/x509_loader.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <linux/asn1_decoder.h>
 #include <linux/kernel.h>
 #include <linux/key.h>
 #include <keys/asymmetric-type.h>
@@ -8,23 +9,21 @@ int x509_load_certificate_list(const u8 cert_list[],
 			       const unsigned long list_size,
 			       const struct key *keyring)
 {
+	size_t plen, llen, vlen;
 	key_ref_t key;
 	const u8 *p, *end;
-	size_t plen;
 
 	p = cert_list;
 	end = p + list_size;
 	while (p < end) {
-		/* Each cert begins with an ASN.1 SEQUENCE tag and must be more
-		 * than 256 bytes in size.
-		 */
+		/* Each cert begins with an ASN.1 SEQUENCE tag */
 		if (end - p < 4)
 			goto dodgy_cert;
-		if (p[0] != 0x30 ||
-		    p[1] != 0x82)
+		if (p[0] != 0x30)
 			goto dodgy_cert;
-		plen = (p[2] << 8) | p[3];
-		plen += 4;
+		if (asn1_decode_length(p, end - p, &llen, &vlen))
+			goto dodgy_cert;
+		plen = 1 + llen + vlen;
 		if (plen > end - p)
 			goto dodgy_cert;
 
-- 
2.53.0

