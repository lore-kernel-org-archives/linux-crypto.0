Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796845685;
	b=4AM97OrNrQJu/F2Bh8rKjfvJs1D36PoLYSNZ4nJXTXiL5IcJSb0roo2oDyQX8176Ljof
	 EWvr9ksMtB8lESJbMvAvAU7ZqsZhsOM+Wd31Rw0YFgTFExFv4Qkhm4xbuFZ9AkCuHzL0r
	 X03YyuHU7WUaJTt3Oj7WX/iftAwIZmwHTJ+gY5sfY8rQStJnAyK8wmb2w0KL+x+OxDEhF
	 vpruDan+O+d+kEtEVoIieMnsMjCxxO5TAI30KHIeV3nALfKrXdQvhNbfbzvO2Iah2+pk1
	 uUg2wq9k/HLPs1UoLjft2eQ5FjR//8/eTERjr4AA10VsAyVTaLUJvQrj74DvSnxq9tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845685;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fEmjYk9tnRMfJqI9c29VGXAECn5koHrehIDoDBuulCw=;
	b=rC53A8CIp4QZ3W/InYv80OqeMjFZxeuI/Mh21EcZzX45Jmb9CbXI8J+Pasb10r597DXG
	 CO/gw2WDVozejybIO4yIe0nNcnrc10GRAH9FaaLgKiExubGq9eoU8VWHC2zQPv/kISKvk
	 46j8cNQcEs5gZPcDxGDoRhAwD+astHIE35b1orY2IF/iBSracEUyT32tB99soSqyKt2RR
	 UwMbiCgh0AtgkpQh7NBCOIN7XCNxe2g8Mb/+N0FIgpENiL1BYuGaEiU4SJOUypiPzKJG6
	 9Tr0YRZAjARJzjB2N6myVqwIZCgF5PBbMRi3nZEsmrqNeDTkEQZwA28wYjxX5vkgLOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvyrI4fO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB9E606A31A;
	Wed,  9 Dec 2026 19:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvyrI4fO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796845685;
	b=0dHdxakwp9+4hVB3JngcsL8Mxv27mZcskvCw35ZsF+r69Nj81iEoQH/pzYnxFOhx/iQy
	 dci5AyLp/49hI+fZfz6dc0sfloPK3v1RsDo/sSFzlaE6BZFQgLj58j1A5HSTyURNnqBzh
	 akeGtKSCIBXH2Tt849MG1RADZrL6+930saur652DkSEGabHfliCdH0WYIPCXIfwGPo8+T
	 VPqhVyFLN62qrWrqfmWpUYq7yp+2lRcbTw4tAy+VjXjuYgrlmO5Kn7gwz2E+LF2QkjyfI
	 HDtXvZumIVm+VV6D00CewkSIi5Sql/1oxyalg+PJ4nSXMyp8Vb4THyJdOpNXODzHtVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796845685;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fEmjYk9tnRMfJqI9c29VGXAECn5koHrehIDoDBuulCw=;
	b=KSlJ9n0M5gE69GjeQmPK2qYWdk+x6hz7bbJ8OmVYwxB8vB2QFbdoA2SkAJURDGHD0o08
	 8/PSzKpPEBttSP51u/goph7YL38YzSGIYshdBOCi3sl0CgCOXnkM9y0uVaTIgjkiafZZW
	 5jpRiB9gbPSl/KSzL4cuQAJr88vJRnZYayJecMezKF0yC1m5pnXwd6r1e116tC5bqM+yh
	 CZEgqmUHvFBMNOdGGapYs01qBojcVrsKmr5NnDH0x9S/MeJxWF+G8sSrSyaLUsAYzZiqj
	 N8Rw5rB3AeooHlnKaLrWLZUjhR3cqXSKrDa2kxyPGg9kqsfKR//Wnr1XFZVs32ZK3vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B00791F00A04;
	Wed,  9 Dec 2026 19:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845685;
	bh=fEmjYk9tnRMfJqI9c29VGXAECn5koHrehIDoDBuulCw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LvyrI4fO03XG6zDtUabibX/BbuHv5F2qgzXmX0O/nHI5EGiXbXpnyMs5Yg/AAh79u
	 4usdRJvN6wxdsmIXDgH0vvX+cynbn2UGuU0WHj9EWve/O9gC9yvP6Xh3roxghlihHz
	 9mZP4gTWmK/mfRoI01Rt/rriDTpqauai0zcBH1PtTz38XBFjVfc6vMJN03FJbkhI47
	 58t9Qg2u5xlOvQTgJWVlY0e+ZG9No/YW75+5uKgUdS3vwgYdRJvf0qY3Rvke4cKV4l
	 aAHDX8Y1OAyXIMUL2wBxY9X6/o8spKh9YYtcHGL5XFSTngOgYaf38fIyZPSQ+qBRDY
	 Dp/VZHRNdDyDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F7B051B56;
	Wed,  9 Dec 2026 19:48:04 +0000 (UTC)
From: John Vrachnis via B4 Relay <devnull+john.al.vra.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 21:48:03 +0200
Subject: [PATCH RFC 1/2] crypto: asymmetric_keys/x509 - Use the obsolete
 authorityKeyIdentifier
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-x509-obsolete-akid-v1-1-508e015502b6@gmail.com>
References: <20261209-x509-obsolete-akid-v1-0-508e015502b6@gmail.com>
In-Reply-To: <20261209-x509-obsolete-akid-v1-0-508e015502b6@gmail.com>
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-kernel@vger.kernel.org, John Vrachnis <john.al.vra@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796845683; l=5944;
 i=john.al.vra@gmail.com; s=20261124; h=from:subject:message-id;
 bh=YEDVDJ52SbejnhDGATiJ8aOotDteNzsGq9r4payq2gE=;
 b=m2v2jX9U88Dj0Y4YaeEQ4TnH22yVyzvfLdBZCmIKTPwJyrDihZ2mbs6VkOZ2yj7wBTm06uvXt
 EDhWghrUkW7AoCPIeIWMemXb5xWBPejDDnLCEIe1H9mP39rjCVS016E
X-Developer-Key: i=john.al.vra@gmail.com; a=ed25519;
 pk=dsOoK9BfFDyY0QBd5ot7lbyvsclTm7pCUIO6KCzcalc=
X-Endpoint-Received: by B4 Relay for john.al.vra@gmail.com/20261124 with
 auth_id=1629
X-Original-From: John Vrachnis <john.al.vra@gmail.com>
Reply-To: john.al.vra@gmail.com
Content-Transfer-Encoding: 7bit

From: John Vrachnis <john.al.vra@gmail.com>

Some firmware ships certificates in the UEFI db that name their signer
only in the obsolete authorityKeyIdentifier extension, OID 2.5.29.1,
from the X.509 v2 drafts, rather than in the RFC 5280 one (2.5.29.35).
Two such certificates on a Gigabyte X670 AORUS ELITE AX (BIOS F42f)
make every boot log:

  integrity: Loading X.509 certificate: UEFI:db
  integrity: Problem loading X.509 certificate -22
  integrity: Error adding keys to platform keyring UEFI:db

Both certificates have Subject == Issuer == "CN=GIGABYTE", no
subjectKeyIdentifier and no 2.5.29.35 extension, and are signed by a
different GIGABYTE key, which the 2.5.29.1 extension identifies:

  2.5.29.1: SEQUENCE {
    [0] keyIdentifier  (16 bytes)
    [1] certIssuer     Name: CN=GIGABYTE
    [2] serialNumber
  }

The parser doesn't know 2.5.29.1, so x509_check_for_self_signed() sees
a self-issued certificate with no AKID, takes it to be self-signed and
verifies its signature against its own key.  That fails with -EINVAL,
and the certificate is rejected.  The same certificate with a 2.5.29.35
AKID naming the same key loads.

Recognise 2.5.29.1 and, only when there is no 2.5.29.35 extension, use
its keyIdentifier as auth_ids[1], as if it had come from 2.5.29.35.
certIssuer in the old form is a Name rather than GeneralNames, so
x509_akid_decoder can't parse the extension; take only the [0] field
and ignore an extension that is malformed or lacks it, as before.

This doesn't make signature checking any weaker.  A certificate
whose 2.5.29.1 keyIdentifier names its own key is still verified as
self-signed.  One that names another key is treated as not self-signed,
as with 2.5.29.35, so keyrings that have a restriction only accept it
if restrict_link_by_signature() finds that key in the trust keyring and
verify_signature() succeeds.

This patch was written with the help of an AI coding assistant (Claude
Code with Claude Opus 5.5), which wrote the code and this description
from the root-cause analysis and test plan I gave it, built and tested
it under virtme-ng, and ran checkpatch and sparse.  I reviewed all of
it.

Signed-off-by: John Vrachnis <john.al.vra@gmail.com>
---
 crypto/asymmetric_keys/x509_cert_parser.c | 67 +++++++++++++++++++++++++++++++
 include/linux/oid_registry.h              |  1 +
 2 files changed, 68 insertions(+)

diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetric_keys/x509_cert_parser.c
index bfd10f019..aa497715b 100644
--- a/crypto/asymmetric_keys/x509_cert_parser.c
+++ b/crypto/asymmetric_keys/x509_cert_parser.c
@@ -36,6 +36,8 @@ struct x509_parse_context {
 	const void	*raw_akid;		/* Raw authorityKeyId in ASN.1 */
 	const void	*akid_raw_issuer;	/* Raw directoryName in authorityKeyId */
 	unsigned	akid_raw_issuer_size;
+	const u8	*raw_old_akid;		/* Raw obsolete authorityKeyId */
+	size_t		raw_old_akid_size;
 };
 
 /*
@@ -55,6 +57,60 @@ void x509_free_certificate(struct x509_certificate *cert)
 }
 EXPORT_SYMBOL_GPL(x509_free_certificate);
 
+/*
+ * Take the keyIdentifier from the obsolete authorityKeyIdentifier extension
+ * (OID 2.5.29.1) of the X.509 v2 drafts, which some firmware vendors still
+ * use instead of the RFC 5280 one:
+ *
+ *	SEQUENCE {
+ *		keyIdentifier		[0] IMPLICIT OCTET STRING OPTIONAL,
+ *		certIssuer		[1] Name OPTIONAL,
+ *		certSerialNumber	[2] IMPLICIT INTEGER OPTIONAL
+ *	}
+ *
+ * certIssuer is a Name, not GeneralNames, so x509_akid_decoder can't parse
+ * it.  Only the keyIdentifier is used.  If the extension is malformed or has
+ * no keyIdentifier, ignore it, as we did before it was recognised.
+ */
+static int x509_note_old_akid(struct x509_parse_context *ctx)
+{
+	const u8 *v = ctx->raw_old_akid;
+	size_t vlen = ctx->raw_old_akid_size;
+	struct asymmetric_key_id *kid;
+	size_t hdr, len;
+
+	if (vlen < 2 || v[0] != (ASN1_CONS_BIT | ASN1_SEQ))
+		return 0;
+	if (v[1] < 0x80) {
+		hdr = 2;
+		len = v[1];
+	} else if (v[1] == 0x81 && vlen >= 3) {
+		hdr = 3;
+		len = v[2];
+	} else if (v[1] == 0x82 && vlen >= 4) {
+		hdr = 4;
+		len = (v[2] << 8) | v[3];
+	} else {
+		return 0;
+	}
+	if (len != vlen - hdr)
+		return 0;
+	v += hdr;
+	vlen -= hdr;
+
+	/* [0] IMPLICIT OCTET STRING, short form length */
+	if (vlen < 2 || v[0] != (ASN1_CONT << 6) ||
+	    v[1] == 0 || v[1] >= 0x80 || v[1] > vlen - 2)
+		return 0;
+
+	kid = asymmetric_key_generate_id(v + 2, v[1], "", 0);
+	if (IS_ERR(kid))
+		return PTR_ERR(kid);
+	pr_debug("obsolete authkeyid %*phN\n", kid->len, kid->data);
+	ctx->cert->sig->auth_ids[1] = kid;
+	return 0;
+}
+
 /*
  * Parse an X.509 certificate
  */
@@ -96,6 +152,10 @@ struct x509_certificate *x509_cert_parse(const void *data, size_t datalen)
 			pr_warn("Couldn't decode AuthKeyIdentifier\n");
 			return ERR_PTR(ret);
 		}
+	} else if (ctx->raw_old_akid) {
+		ret = x509_note_old_akid(ctx);
+		if (ret < 0)
+			return ERR_PTR(ret);
 	}
 
 	cert->pub->key = kmemdup(ctx->key, ctx->key_size, GFP_KERNEL);
@@ -631,6 +691,13 @@ int x509_process_extension(void *context, size_t hdrlen,
 		return 0;
 	}
 
+	if (ctx->last_oid == OID_authorityKeyIdentifierObsolete) {
+		/* Only used if there is no authorityKeyIdentifier */
+		ctx->raw_old_akid = v;
+		ctx->raw_old_akid_size = vlen;
+		return 0;
+	}
+
 	if (ctx->last_oid == OID_basicConstraints) {
 		/*
 		 * Get hold of the basicConstraints
diff --git a/include/linux/oid_registry.h b/include/linux/oid_registry.h
index ebce40285..83b03e51d 100644
--- a/include/linux/oid_registry.h
+++ b/include/linux/oid_registry.h
@@ -91,6 +91,7 @@ enum OID {
 	OID_generationalQualifier,	/* 2.5.4.44 */
 
 	/* Certificate extension IDs */
+	OID_authorityKeyIdentifierObsolete,	/* 2.5.29.1 */
 	OID_subjectKeyIdentifier,	/* 2.5.29.14 */
 	OID_keyUsage,			/* 2.5.29.15 */
 	OID_subjectAltName,		/* 2.5.29.17 */

-- 
2.56.1


