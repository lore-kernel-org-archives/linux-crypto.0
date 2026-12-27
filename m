Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371586;
	b=JKE5fOTNPxzHHlApP8nhJB/99iH+7Sf6MGU7YCVgACleH6XtCxAYz+cxEDZUPZL4/1rI
	 /YRoaeegouhUdT7Z/DpJadmFiK91XgkPkkyagQnrsTLFMWdXnMyaNW8tAnZDWH+R91uLc
	 Bq2tkIkHnw4vfFDMemLVvZGJQj3dRYVD9EfocZEBoXhoUWEh3M4qRiOiqM3IJq97yyhZN
	 sxgyIdGTUXXm3LIi8Fb2UKcXvJxdPuC7R7cjBfMqCLOMpo4bLfQSvzmzMr5xSvSrjbcfM
	 ADJp65CYen++C9eN7V+3FXis0zyGBaDRScqfJCtSwSgu6pB7W8eTHwmXaD58fboQAJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371586;
	h=DMARC-Filter:Received:Received:Message-Id:In-Reply-To:References:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 To:Cc;
	bh=MOvhyMlw2uo9+25qLtCmtzo/mim09LynwK2tUyqmLKA=;
	b=PE4fJbuKGH2SyT8MAKQiA9NqkLiA9ihSV8doppf6lJ4ecn1qBnhvgMCT47IGZEgoD9ID
	 XTNcxYhu6dGeHJnM+ax6ryeMiHdB1Z5ZOVUxG8hGMubwwb3bV7Quvr+bvAcibWq6Yhom6
	 //BpHWHn6l51q8EAMvNHOoficSeOvnrqNkrQDRXlqi+3qLiqJNcZAnMkW3yvqGPmQjOIR
	 OXOiD3ZldjbZZmNMsahaBKLvdPcfPDX55GvyUbonJfreDtIwlktoYr73ZlOXUY4aON8NA
	 mnY497Jt6fU/VpiQLmwYieb60f9lZIJ+BMJG6Oq9jHON7ipuJWQZM3D1JOpEzcreD6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6643606A31A;
	Sun, 27 Dec 2026 11:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6643606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 2A7F4C92;
	Sun, 27 Dec 2026 12:39:38 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id D9F12603145B; Sun, 27 Dec 2026 12:39:37 +0100 (CET)
Message-Id: <8efea256fb8e9af0484b7e524fd2800d7f490e80.1798270512.git.lukas@wunner.de>
In-Reply-To: <cover.1798270512.git.lukas@wunner.de>
References: <cover.1798270512.git.lukas@wunner.de>
From: Lukas Wunner <lukas@wunner.de>
Date: Sun, 27 Dec 2026 12:35:01 +0100
Subject: [PATCH 1/2] X.509: Support Subject Key Identifier larger than 127
 bytes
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

Ørjan reports that an X.509 certificate provided by the UEFI firmware on
a Lenovo Yoga Pro 7 14IMH9 cannot be parsed by x509_process_extension()
because the function incorrectly assumes that the Subject Key Identifier
never exceeds 127 bytes:  Larger sizes are encoded in ASN.1 "long form",
which the function does not support.

Overcome this limitation by introducing an asn1_decode_length() helper
supporting both "short form" and "long form" length encoding and use it
in x509_process_extension() to determine the length of the Subject Key
Identifier.

Reported-by: Ørjan K. Albriktsen <orjan.albriktsen@gmail.com>
Tested-by: Ørjan K. Albriktsen <orjan.albriktsen@gmail.com>
Closes: https://lore.kernel.org/r/CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com/
Signed-off-by: Lukas Wunner <lukas@wunner.de>
---
 crypto/asymmetric_keys/x509_cert_parser.c | 14 ++++++----
 include/linux/asn1_decoder.h              |  3 +++
 lib/asn1_decoder.c                        | 45 +++++++++++++++++++++++++++++++
 3 files changed, 57 insertions(+), 5 deletions(-)

diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetric_keys/x509_cert_parser.c
index bfd10f0..c14fbbf 100644
--- a/crypto/asymmetric_keys/x509_cert_parser.c
+++ b/crypto/asymmetric_keys/x509_cert_parser.c
@@ -574,6 +574,7 @@ int x509_process_extension(void *context, size_t hdrlen,
 	struct x509_parse_context *ctx = context;
 	struct asymmetric_key_id *kid;
 	const unsigned char *v = value;
+	size_t llen, _vlen;
 
 	pr_debug("Extension: %u\n", ctx->last_oid);
 
@@ -581,14 +582,17 @@ int x509_process_extension(void *context, size_t hdrlen,
 		/* Get hold of the key fingerprint */
 		if (ctx->cert->skid || vlen < 3)
 			return -EBADMSG;
-		if (v[0] != ASN1_OTS || v[1] != vlen - 2)
+		if (v[0] != ASN1_OTS)
 			return -EBADMSG;
-		v += 2;
-		vlen -= 2;
+		if (asn1_decode_length(v, vlen, &llen, &_vlen))
+			return -EBADMSG;
+		if (vlen != 1 + llen + _vlen)
+			return -EBADMSG;
+		v += 1 + llen;
 
-		ctx->cert->raw_skid_size = vlen;
+		ctx->cert->raw_skid_size = _vlen;
 		ctx->cert->raw_skid = v;
-		kid = asymmetric_key_generate_id(v, vlen, "", 0);
+		kid = asymmetric_key_generate_id(v, _vlen, "", 0);
 		if (IS_ERR(kid))
 			return PTR_ERR(kid);
 		ctx->cert->skid = kid;
diff --git a/include/linux/asn1_decoder.h b/include/linux/asn1_decoder.h
index b41bce8..e69934f 100644
--- a/include/linux/asn1_decoder.h
+++ b/include/linux/asn1_decoder.h
@@ -18,4 +18,7 @@ extern int asn1_ber_decoder(const struct asn1_decoder *decoder,
 			    const unsigned char *data,
 			    size_t datalen);
 
+int asn1_decode_length(const unsigned char *data, size_t datalen, size_t *llen,
+		       size_t *vlen);
+
 #endif /* _LINUX_ASN1_DECODER_H */
diff --git a/lib/asn1_decoder.c b/lib/asn1_decoder.c
index 5738ae2..451eb5a7 100644
--- a/lib/asn1_decoder.c
+++ b/lib/asn1_decoder.c
@@ -518,5 +518,50 @@ int asn1_ber_decoder(const struct asn1_decoder *decoder,
 }
 EXPORT_SYMBOL_GPL(asn1_ber_decoder);
 
+/**
+ * asn1_decode_length - Decode length of an ASN.1 TLV triplet
+ * @data: Pointer to the TLV triplet
+ * @datalen: Length of @data buffer
+ * @llen: Returns the length of the TLV's Length component
+ * @vlen: Returns the length of the TLV's Value component
+ *
+ * Decode the length of an ASN.1 Type/Length/Value triplet and return it in
+ * @llen and @vlen.  Supports short and long form encoding, but not indefinite
+ * length encoding for simplicity.  Supports only a @vlen up to 4 GBytes.
+ * Caller must ensure that @datalen is >= 2.  Caller is responsible for
+ * checking that @datalen equals or exceeds the returned length of the
+ * TLV triplet, which is 1 + @llen + @vlen.
+ *
+ * Return 0 on success or -EBADMSG on indefinite length encoding, insufficient
+ * @datalen or overflow.
+ */
+int asn1_decode_length(const unsigned char *data, size_t datalen, size_t *llen,
+		       size_t *vlen)
+{
+	__be32 longform = 0;
+
+	if (data[1] < ASN1_INDEFINITE_LENGTH) {
+		*vlen = data[1];
+		*llen = 1;
+		return 0;
+	}
+
+	if (data[1] == ASN1_INDEFINITE_LENGTH)
+		return -EBADMSG; /* unsupported for now */
+
+	*llen = data[1] & ~ASN1_INDEFINITE_LENGTH;
+	if (*llen + 2 > datalen)
+		return -EBADMSG;
+	if (*llen > sizeof(longform))
+		return -EBADMSG;
+
+	memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *llen);
+	*vlen = be32_to_cpu(longform);
+	*llen += 1;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(asn1_decode_length);
+
 MODULE_DESCRIPTION("Decoder for ASN.1 BER/DER/CER encoded bytestream");
 MODULE_LICENSE("GPL");
-- 
2.53.0

