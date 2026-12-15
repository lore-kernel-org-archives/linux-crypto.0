Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330374;
	b=aIM15xuyAvfwxfJfLX9dJxQCXe3gW/Pqzl/v/ib+HqNgEY1S3bC33tsXdVzGnRSE7hb5
	 kHywbN2lsB1a55xQsGBxqnnhYA3d2DVolwNqORW+ruf40dlJQORRoQFd8mxgixB18T3TT
	 pmO6sg1cMG7vUoMpJUbf/I0g4l+EhpSEoL4+JBYH+W2Pz1SXOli8OJM5EvuB7zth5wBqs
	 yX7aryIhaqqY3ohI+p4oPH7RLIL4dID9BZNokfT3gFIp6zhkJqfTF2kW/GtP1AgTto1Hp
	 8QLSZ3e4U+xfcDu8F8mNWqyh0cOMpt9KdhNlcLL042wFomILQultNWD7/ICMSSiCqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330374;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9hIUX3lOvtv1d4PHN3GKwrVOg3kpcPinQCKKa8O3orY=;
	b=SP6dJCtOl76XFnwUJf+n5XdnMM9slchjaahOUpQ+IFPMVUJnaoEGuoNw7YNhS5x4gk1y
	 t8+xOaQhaHBiKzE9FG512uXp/K9LUMsjyXl3Oc89k4GBsDYPUXdRdPYrf4au7B7jf98KM
	 Q9HatnDzG2w2hTSzIOtPb7fzgAUlxtfWTg8qYqmKXWNtqnkHcp7mBT7BxP4ApBxjOZq+E
	 7PcTrcXAacLcMB3F1+6/5bMFLu5bLTTuF1HsPkrwJwNmxNdWXWUBFguh/yeVrwmSF9QQk
	 gp4VOyEDh165SSX2/YsxHW9ITvNIJ2zNdFFxiwhkagw9kk2rxa9vlZtsekTetoE3PnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF375606A31D;
	Tue, 15 Dec 2026 10:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF375606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id B0D18C04;
	Tue, 15 Dec 2026 11:26:10 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 8A36C600E61A; Tue, 15 Dec 2026 11:26:10 +0100 (CET)
Date: Tue, 15 Dec 2026 11:26:10 +0100
From: Lukas Wunner <lukas@wunner.de>
To: =?iso-8859-1?Q?=D8rjan_K=2E?= Albriktsen <orjan.albriktsen@gmail.com>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	dhowells@redhat.com, ignat@linux.win
Subject: Re: [BUG] X.509: Subject Key Identifier parsing assumes short-form
 DER length
Message-ID: <ayEVwgQM3XPN3Sjg@wunner.de>
References: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>

On Tue, Dec 08, 2026 at 08:11:40PM +0100, Ørjan K. Albriktsen wrote:
> On a Lenovo Yoga Pro 7 14IMH9 (83E2), running Fedora Kinoite 45 with
> kernel 7.3.8-300.fc45.x86_64, the following messages appear during
> boot:
> 
> integrity: Loading X.509 certificate: UEFI:db
> integrity: Problem loading X.509 certificate -74

Thanks for the report.  Does the patch below resolve the issue?

-- >8 --

From: Lukas Wunner <lukas@wunner.de>
Subject: [PATCH] X.509: Support Subject Key Identifier longer than 127 bytes

Ørjan reports that an X.509 certificate provided by the UEFI firmware on
a Lenovo Yoga Pro 7 14IMH9 cannot be parsed by x509_process_extension()
because it incorrectly assumes that the Subject Key Identifier never
exceeds 127 bytes.  Larger sizes are encoded in ASN.1 "long form", which
the function does not support.

Overcome this limitation by introducing an asn1_decode_length() helper
supporting both "short form" and "long form" length encoding and use it
in x509_process_extension() to determine the length of the Subject Key
Identifier.

Reported-by: "Ørjan K. Albriktsen" <orjan.albriktsen@gmail.com>
Closes: https://lore.kernel.org/r/CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com/
Signed-off-by: Lukas Wunner <lukas@wunner.de>
---
 crypto/asymmetric_keys/x509_cert_parser.c | 14 +++++---
 include/linux/asn1_decoder.h              |  3 ++
 lib/asn1_decoder.c                        | 39 +++++++++++++++++++++++
 3 files changed, 51 insertions(+), 5 deletions(-)

diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetric_keys/x509_cert_parser.c
index bfd10f0195e0..c14fbbffb4a4 100644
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
index b41bce82a191..e69934fb4cb1 100644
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
index 5738ae286b41..530956994109 100644
--- a/lib/asn1_decoder.c
+++ b/lib/asn1_decoder.c
@@ -518,5 +518,44 @@ int asn1_ber_decoder(const struct asn1_decoder *decoder,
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
+ * Caller must ensure that @datalen is >= 2.
+ *
+ * Return 0 on success or -EBADMSG on insufficient @datalen or overflow.
+ */
+int asn1_decode_length(const unsigned char *data, size_t datalen, size_t *llen,
+		       size_t *vlen)
+{
+	u32 longform = 0;
+
+	if (data[1] < 128) {
+		*vlen = data[1];
+		*llen = 1;
+		return 0;
+	}
+
+	*llen = data[1] & 0x7f;
+	if (*llen + 2 > datalen)
+		return -EBADMSG;
+	if (*llen > sizeof(longform))
+		return -EBADMSG;
+
+	memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);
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

