Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551580;
	b=GJ4voFl8QL/s3FVpAG/yjahAH/6/Hfr3v9iIFqe3cpdwEGHK30L/g5C5dLocwvFICxWq
	 q18Ykr4Nc0sVbgJQkfyABmBtfrS3pIso+bN8Y9gXgEKURQlnbEyUUfCsQGxmMS2Bsofy/
	 aw+Qu3lKUFqWdvmPyqaiWhC0bCaev+mwJN6IyoO+wmGCd8CaZscwRkLaSez5pIcF88qKp
	 b1w5W0KmBd8aWl1uwvze8wnElomihpfZQRrinsRdz8CYZmrAvi2D6z1vAd6jNep+EoY8N
	 4gthalNe+r45GX9xRnKcJE8Do9ZuDj9cR3fREfWKq3HYq+FiGgAYIG1JmIVMcSfdjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pSRuYbH8tnO5JOWX95roygNSixAoaRiRxO1xo/lNAcA=;
	b=k3DvOCxxd1kzBGdkOkYYseaQSRTHCxRLJ/0y+Nse6EoiMjFjLjF3mel4ai0MizpCFuP0
	 kVUU8g7BSsV9usvlcUT3m+kjMAgxwgAcjIYno9OlgSqJgogAYNTDEuSw6MUU9XI9WfcZ2
	 rkT54ldraC21eecg0P4vrdbrA4Qfq69h8q1L8yHfST4wR1yHqAYpPKM70cGzLQo19ipxO
	 uWByKpXzQJ+Yysivvsz3Lb9zPaNuSEYLw4puuTmBD1GPKjvDzn/SBsfqS7Vqi7t0HmLfi
	 HhlUr9SXTevFk7DFckDff7PM8mhAuAwo0jjq39bDBY9EWtAyPQAEh//rSN8HCnzzBFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xsmpv/9g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E4A46606A688;
	Thu, 17 Dec 2026 23:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsmpv/9g
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 19BA01F008B3;
	Thu, 17 Dec 2026 23:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551579;
	bh=pSRuYbH8tnO5JOWX95roygNSixAoaRiRxO1xo/lNAcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xsmpv/9gTBLaza0fiW64woYnE7KjYPOgX7dWgXwDJzQhhd6Qrhb5TzFyPhLCv9zpo
	 uOz3W9oEe+HQtjTKj1kDKDTo+ldh2+XmztnblQ7kWkb7eynptRkn9biwGCYcmXnxbC
	 p9onKu96VVj9nRB3YQ9SAxywFoGsV+TdYgdxtotaZiVfY5/uTRFFULOsXFkD3TngwJ
	 33rbc85i6P9IAbWy5HhsUPBnHa0FBCPDgTQgebiZXU4QibcouNwPGy4Ki4SIsu0L62
	 ClWNax5EpRQv//2pRZIUQRvfU8Oak9mYwfJPPB0icnkt9c1GaR9+bh1Igr7AgGoSXM
	 I4FbXRIb1ZGKQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 27/38] KEYS: trusted: Recognize optional TPMKey fields
Date: Fri, 18 Dec 2026 01:50:55 +0200
Message-ID: <20261217235106.2732079-28-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

An optional field other than emptyAuth can send a TPMKey down the legacy
blob path. Decode optional fields without retrying malformed ASN.1 as a
legacy blob. Accept empty policy sequences and reject unsupported forms.

Require a minimally encoded, non-negative parent handle. For example,
0x81000001 needs the leading zero in the DER INTEGER 00 81 00 00 01.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/tpm2key.asn1   | 24 +++++++++
 security/keys/trusted-keys/trusted_tpm2.c | 60 ++++++++++++++++++++++-
 2 files changed, 83 insertions(+), 1 deletion(-)

diff --git a/security/keys/trusted-keys/tpm2key.asn1 b/security/keys/trusted-keys/tpm2key.asn1
index f57f869ad600..dc3c37340326 100644
--- a/security/keys/trusted-keys/tpm2key.asn1
+++ b/security/keys/trusted-keys/tpm2key.asn1
@@ -5,7 +5,31 @@
 TPMKey ::= SEQUENCE {
 	type		OBJECT IDENTIFIER ({tpm2_key_type}),
 	emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL,
+	policy		[1] EXPLICIT TPMPolicySequence OPTIONAL,
+	secret		[2] EXPLICIT OCTET STRING OPTIONAL ({tpm2_key_secret}),
+	authPolicy	[3] EXPLICIT TPMAuthPolicySequence OPTIONAL,
+	description	[4] EXPLICIT UTF8String OPTIONAL,
+	rsaParent	[5] EXPLICIT BOOLEAN OPTIONAL ({tpm2_key_rsa_parent}),
 	parent		INTEGER ({tpm2_key_parent}),
 	pubkey		OCTET STRING ({tpm2_key_pub}),
 	privkey		OCTET STRING ({tpm2_key_priv})
 	}
+
+-- A one-member CHOICE lets the decoder accept empty sequences.
+TPMPolicySequence ::= SEQUENCE OF CHOICE {
+	policy	TPMPolicy ({tpm2_key_policy})
+	}
+
+TPMPolicy ::= SEQUENCE {
+	commandCode	[0] EXPLICIT INTEGER,
+	commandPolicy	[1] EXPLICIT OCTET STRING
+	}
+
+TPMAuthPolicySequence ::= SEQUENCE OF CHOICE {
+	authPolicy	TPMAuthPolicy ({tpm2_key_auth_policy})
+	}
+
+TPMAuthPolicy ::= SEQUENCE {
+	name		[0] EXPLICIT UTF8String OPTIONAL,
+	policy		[1] EXPLICIT TPMPolicySequence
+	}
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 7c49c63ecfbd..3edf551deb6e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -103,6 +103,7 @@ struct tpm2_key_context {
 	u32 pub_len;
 	const u8 *priv;
 	u32 priv_len;
+	bool has_policy;
 };
 
 static int tpm2_key_decode(struct trusted_key_payload *payload,
@@ -121,6 +122,9 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	if (ret < 0)
 		return ret;
 
+	if (ctx.has_policy)
+		return -EOPNOTSUPP;
+
 	if (ctx.priv_len + ctx.pub_len > MAX_BLOB_SIZE)
 		return -EINVAL;
 
@@ -140,13 +144,62 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	return 0;
 }
 
+int tpm2_key_policy(void *context, size_t hdrlen,
+		    unsigned char tag,
+		    const void *value, size_t vlen)
+{
+	struct tpm2_key_context *ctx = context;
+
+	ctx->has_policy = true;
+	return 0;
+}
+
+int tpm2_key_secret(void *context, size_t hdrlen,
+		    unsigned char tag,
+		    const void *value, size_t vlen)
+{
+	return -EOPNOTSUPP;
+}
+
+int tpm2_key_auth_policy(void *context, size_t hdrlen,
+			 unsigned char tag,
+			 const void *value, size_t vlen)
+{
+	return -EOPNOTSUPP;
+}
+
+int tpm2_key_rsa_parent(void *context, size_t hdrlen,
+			unsigned char tag,
+			const void *value, size_t vlen)
+{
+	const u8 *v = value;
+
+	if (vlen != 1)
+		return -EBADMSG;
+	if (*v)
+		return -EOPNOTSUPP;
+
+	return 0;
+}
+
 int tpm2_key_parent(void *context, size_t hdrlen,
 		  unsigned char tag,
 		  const void *value, size_t vlen)
 {
 	struct tpm2_key_context *ctx = context;
 	const u8 *v = value;
-	int i;
+	size_t i;
+
+	if (!vlen || (v[0] & 0x80))
+		return -EBADMSG;
+	if (vlen > 1 && !v[0]) {
+		if (!(v[1] & 0x80))
+			return -EBADMSG;
+		v++;
+		vlen--;
+	}
+	if (vlen > sizeof(u32))
+		return -EBADMSG;
 
 	ctx->parent = 0;
 	for (i = 0; i < vlen; i++) {
@@ -386,6 +439,11 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 
 	rc = tpm2_key_decode(payload, options, &blob, &blob_len);
 	if (rc) {
+		if (rc != -EBADMSG ||
+		    (payload->blob_len &&
+		     payload->blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)))
+			return rc;
+
 		/* old form */
 		blob = payload->blob;
 		blob_len = payload->blob_len;
-- 
2.47.3

