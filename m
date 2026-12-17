Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551503;
	b=Rtk7vdYW/8uNNph5K6Z1ayTj39DiiKUmlMv/ASx/vTUCLeBaCV417PHYHkUTsh30kFkL
	 /nyTjGzqGDCj6ppAjYgKAiH27RZk8GmhAJlSbZ2j7Uggws7j0J7Kr554d9oyn/UsLpAl+
	 gYgP8Znh3duD2WMFKg+wxxdVEY0cQ3GyQ7x1aAKfMIRBmIqrcECfKRxQz8YgKN1ntVGcm
	 A5dr+oeSZxns24pgi0ybNKwidsjTGlwvetNmuJiREL/I3mGyA53B9ffPEKfiFPBaL7Yhg
	 oIrrGQcMSjHop/OXp/liFzfQcchanklN5mCPBAXbNBNMLP4MjLWS5YVhITYFePDFrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JMjNpVOU95jLOG2aMWpCWzUOELhO9t+IQcsY2P+4xvs=;
	b=PiDM+7PPRtoaP2njE2i7K12E5/o89+e/NraSYiAkIyIQjFqFeYS7143FVsRv90uk7Q/T
	 N/FThqol5/s6fVTJpzQM6ikLZcGrZq3qDvFc3YMJ2W6I/g9TMezKsuh9etPs7OTpUroHJ
	 eVfC0aQRqQrCFi7a2nHtV4w4+NFo/mIC9qOlOGeIANnozvS0Nzb+D3WpTOYu0ISEwWamM
	 eOOG/cD/7vqp9wJrzz53Q3lPGXbR8eFIZbCE52kv518w8wqptum8abRfaqNk9p76l+tUL
	 qc0BMOk29qaavb2brLJBPex+CdLIjBoD+wN6YZPoeqmceA+kVuvBTElW7n7z6DXVRsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eWK7/jw5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 61F9B606A333;
	Thu, 17 Dec 2026 23:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWK7/jw5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8D0131F000DA;
	Thu, 17 Dec 2026 23:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551503;
	bh=JMjNpVOU95jLOG2aMWpCWzUOELhO9t+IQcsY2P+4xvs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eWK7/jw5pFk85BeK2IIMqzIF6vik+13/pSwbxxhmKS+oJAsUXCnuJIlFBw7NpqB2e
	 MrGZcaXhCBknEeT/fdg37guk5azy5Mpnzgx5ILI/KPmPbptTenCGqnphH7J4f2XdkU
	 H4+TjDnuFFcaIZA+52KLkKWuxkS11IFBykzVLZs/EmyoFaNeiJq0/9JfL/tnR338SD
	 63c8RIb+Uf22YCxVXgGOO+9nClnWLnuDchZo/iO2iVgY2R83iwBuyJSAFhs0AqxpQe
	 60PNN3W6QRoSa57alkMUJIRuM+GtwA8l63w4OHweUjgIrASkF05tM8qf/0vzRPfzOl
	 t4CP/WXIXTdGg==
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
Subject: [PATCH v5 07/38] tpm2-sessions: Resolve handle names before building commands
Date: Fri, 18 Dec 2026 01:50:35 +0200
Message-ID: <20261217235106.2732079-8-jarkko@kernel.org>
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

Looking up a Name while building a command requires another TPM command.
Resolve Names first and pass them to tpm_buf_append_name(). For example:

  TPM2_Load:        read the storage parent's Name with TPM2_ReadPublic
  TPM2_PCR_Extend:  use the four-byte big-endian PCR index

Export tpm2_read_public() for trusted keys and check the handle count
before indexing the Name arrays.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c               |  96 ++++++++++-
 drivers/char/tpm/tpm2-sessions.c          | 189 ++++------------------
 include/linux/tpm.h                       |   5 +-
 security/keys/trusted-keys/trusted_tpm2.c |  46 ++++--
 4 files changed, 162 insertions(+), 174 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 431f4fa6111b..a259e7658512 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -1,6 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2014, 2015 Intel Corporation
+ * Copyright (C) 2018 James.Bottomley@HansenPartnership.com
+ * Copyright (C) 2026 Opinsys Oy
  *
  * Authors:
  * Jarkko Sakkinen <jarkko.sakkinen@linux.intel.com>
@@ -15,6 +17,7 @@
 #include "linux/tpm.h"
 #include "tpm.h"
 #include <crypto/hash_info.h>
+#include <crypto/sha2.h>
 #include <linux/unaligned.h>
 
 static bool disable_pcr_integrity;
@@ -194,11 +197,11 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_PCR_EXTEND);
 
 	if (!disable_pcr_integrity) {
-		rc = tpm_buf_append_name(chip, buf, pcr_idx, NULL);
-		if (rc) {
-			tpm2_end_auth_session(chip);
+		__be32 pcr_idx_be = cpu_to_be32(pcr_idx);
+
+		rc = tpm_buf_append_name(chip, buf, pcr_idx, (u8 *)&pcr_idx_be, sizeof(pcr_idx_be));
+		if (rc)
 			return rc;
-		}
 		tpm_buf_append_hmac_session(chip, buf, 0, NULL, 0);
 	} else {
 		tpm_buf_append_handle(buf, pcr_idx);
@@ -774,3 +777,88 @@ int tpm2_find_cc(struct tpm_chip *chip, u32 cc)
 
 	return -1;
 }
+
+#ifdef CONFIG_TCG_TPM2_HMAC
+/*
+ * Name Size based on TPM algorithm (assumes no hash bigger than 255)
+ */
+static int name_size(const u8 *name)
+{
+	u16 hash_alg = get_unaligned_be16(name);
+
+	switch (hash_alg) {
+	case TPM_ALG_SHA1:
+		return SHA1_DIGEST_SIZE + 2;
+	case TPM_ALG_SHA256:
+		return SHA256_DIGEST_SIZE + 2;
+	case TPM_ALG_SHA384:
+		return SHA384_DIGEST_SIZE + 2;
+	case TPM_ALG_SHA512:
+		return SHA512_DIGEST_SIZE + 2;
+	default:
+		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
+		return -EINVAL;
+	}
+}
+
+/**
+ * tpm2_read_public() - Resolve TPM name for a handle
+ * @chip:	TPM chip to use.
+ * @handle:	TPM handle.
+ * @name:	Buffer for returning the name blob. Must have a capacity of at
+ *		least %TPM2_MAX_NAME_SIZE bytes.
+ *
+ * Context: Sleepable context with chip operations held via tpm_try_get_ops().
+ * Return: Size of the TPM name on success or a negative error code.
+ */
+int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
+{
+	u32 mso = tpm2_handle_mso(handle);
+	off_t offset = TPM_HEADER_SIZE;
+	struct tpm_buf *buf __free(kfree) = NULL;
+	int rc, name_size_alg;
+
+	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
+	    mso != TPM2_MSO_NVRAM) {
+		put_unaligned_be32(handle, name);
+		return sizeof(u32);
+	}
+
+	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	tpm_buf_init(buf, TPM_BUFSIZE);
+	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_READ_PUBLIC);
+	tpm_buf_append_u32(buf, handle);
+
+	rc = tpm_transmit_cmd(chip, buf, 0, "TPM2_ReadPublic");
+	if (rc)
+		return tpm_ret_to_err(rc);
+
+	/* Skip TPMT_PUBLIC: */
+	offset += tpm_buf_read_u16(buf, &offset);
+
+	/*
+	 * Ensure space for the length field of TPM2B_NAME and hashAlg field of
+	 * TPMT_HA (the extra four bytes).
+	 */
+	if (offset + 4 > tpm_buf_length(buf))
+		return -EIO;
+
+	rc = tpm_buf_read_u16(buf, &offset);
+	name_size_alg = name_size(&buf->data[offset]);
+	if (name_size_alg < 0)
+		return name_size_alg;
+
+	if (rc != name_size_alg)
+		return -EIO;
+
+	if (offset + rc > tpm_buf_length(buf))
+		return -EIO;
+
+	memcpy(name, &buf->data[offset], rc);
+	return name_size_alg;
+}
+EXPORT_SYMBOL_GPL(tpm2_read_public);
+#endif /* CONFIG_TCG_TPM2_HMAC */
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 0ac7386e7d42..2bfa8e81206c 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
-
 /*
  * Copyright (C) 2018 James.Bottomley@HansenPartnership.com
+ * Copyright (C) 2026 Opinsys Oy
  *
  * Cryptographic helper routines for handling TPM2 sessions for
  * authorization HMAC and request response encryption.
@@ -136,117 +136,33 @@ struct tpm2_auth {
 	 * handle, but they are part of the session by name, which
 	 * we must compute and remember
 	 */
-	u32 name_h[AUTH_MAX_NAMES];
 	u8 name[AUTH_MAX_NAMES][2 + SHA512_DIGEST_SIZE];
+	u16 name_size_tbl[AUTH_MAX_NAMES];
 };
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-/*
- * Name Size based on TPM algorithm (assumes no hash bigger than 255)
- */
-static int name_size(const u8 *name)
-{
-	u16 hash_alg = get_unaligned_be16(name);
-
-	switch (hash_alg) {
-	case TPM_ALG_SHA1:
-		return SHA1_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA256:
-		return SHA256_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA384:
-		return SHA384_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA512:
-		return SHA512_DIGEST_SIZE + 2;
-	default:
-		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
-		return -EINVAL;
-	}
-}
-
-static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
-{
-	u32 mso = tpm2_handle_mso(handle);
-	off_t offset = TPM_HEADER_SIZE;
-	struct tpm_buf *buf __free(kfree) = NULL;
-	int rc, name_size_alg;
-
-	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
-	    mso != TPM2_MSO_NVRAM) {
-		memcpy(name, &handle, sizeof(u32));
-		return sizeof(u32);
-	}
-
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_READ_PUBLIC);
-	tpm_buf_append_u32(buf, handle);
-
-	rc = tpm_transmit_cmd(chip, buf, 0, "TPM2_ReadPublic");
-	if (rc)
-		return tpm_ret_to_err(rc);
-
-	/* Skip TPMT_PUBLIC: */
-	offset += tpm_buf_read_u16(buf, &offset);
-
-	/*
-	 * Ensure space for the length field of TPM2B_NAME and hashAlg field of
-	 * TPMT_HA (the extra four bytes).
-	 */
-	if (offset + 4 > tpm_buf_length(buf))
-		return -EIO;
-
-	rc = tpm_buf_read_u16(buf, &offset);
-	name_size_alg = name_size(&buf->data[offset]);
-	if (name_size_alg < 0)
-		return name_size_alg;
-
-	if (rc != name_size_alg)
-		return -EIO;
-
-	if (offset + rc > tpm_buf_length(buf))
-		return -EIO;
-
-	memcpy(name, &buf->data[offset], rc);
-	return name_size_alg;
-}
-#endif /* CONFIG_TCG_TPM2_HMAC */
-
 /**
- * tpm_buf_append_name() - add a handle area to the buffer
- * @chip: the TPM chip structure
- * @buf: The buffer to be appended
- * @handle: The handle to be appended
- * @name: The name of the handle (may be NULL)
+ * tpm_buf_append_name() - Append a handle and store TPM name
+ * @chip:	TPM chip to use.
+ * @buf:	TPM buffer containing the TPM command in-transit.
+ * @handle:	TPM handle to be appended.
+ * @name:	TPM name of the handle.
+ * @name_size:	Size of the TPM name.
  *
  * In order to compute session HMACs, we need to know the names of the
- * objects pointed to by the handles.  For most objects, this is simply
- * the actual 4 byte handle or an empty buf (in these cases @name
- * should be NULL) but for volatile objects, permanent objects and NV
- * areas, the name is defined as the hash (according to the name
- * algorithm which should be set to sha256) of the public area to
- * which the two byte algorithm id has been appended.  For these
- * objects, the @name pointer should point to this.  If a name is
- * required but @name is NULL, then TPM2_ReadPublic() will be called
- * on the handle to obtain the name.
+ * objects pointed to by the handles. For permanent and PCR handles this is
+ * the 4-byte big-endian handle; for volatile objects, persistent objects
+ * and NV areas this is the name resolved with tpm2_read_public().
  *
- * As with most tpm_buf operations, success is assumed because failure
- * will be caused by an incorrect programming model and indicated by a
- * kernel message.
+ * An invalid name or authorization area ends the session.
  *
- * Ends the authorization session on failure.
+ * Return: 0 on success or ``-EIO`` on failure.
  */
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name)
+			u32 handle, u8 *name, u16 name_size)
 {
 #ifdef CONFIG_TCG_TPM2_HMAC
-	enum tpm2_mso_type mso = tpm2_handle_mso(handle);
 	struct tpm2_auth *auth;
-	u16 name_size_alg;
 	int slot;
-	int ret;
 #endif
 
 	if (!tpm2_chip_auth(chip)) {
@@ -258,50 +174,28 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
-		ret = -EIO;
 		goto err;
 	}
 	auth = chip->auth;
 	if (auth->session != tpm_buf_length(buf)) {
-		dev_err(&chip->dev, "session state malformed");
-		ret = -EIO;
+		dev_err(&chip->dev, "session state malformed\n");
+		goto err;
+	}
+	if (name_size > TPM2_MAX_NAME_SIZE) {
+		dev_err(&chip->dev, "name too long: %u\n", name_size);
 		goto err;
 	}
 	tpm_buf_append_u32(buf, handle);
 	auth->session += 4;
-
-	if (mso == TPM2_MSO_PERSISTENT ||
-	    mso == TPM2_MSO_VOLATILE ||
-	    mso == TPM2_MSO_NVRAM) {
-		if (!name) {
-			ret = tpm2_read_public(chip, handle, auth->name[slot]);
-		} else {
-			ret = name_size(name);
-		}
-
-		if (ret < 0)
-			goto err;
-
-		name_size_alg = ret;
-	} else {
-		if (name) {
-			dev_err(&chip->dev, "handle 0x%08x does not use a name\n",
-				handle);
-			ret = -EIO;
-			goto err;
-		}
-	}
-
-	auth->name_h[slot] = handle;
-	if (name)
-		memcpy(auth->name[slot], name, name_size_alg);
+	memcpy(auth->name[slot], name, name_size);
+	auth->name_size_tbl[slot] = name_size;
 #endif
 	return 0;
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 err:
 	tpm2_end_auth_session(chip);
-	return tpm_ret_to_err(ret);
+	return -EIO;
 #endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
@@ -629,22 +523,12 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	attrs = chip->cc_attrs_tbl[i];
 
 	handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
-
-	/*
-	 * just check the names, it's easy to make mistakes.  This
-	 * would happen if someone added a handle via
-	 * tpm_buf_append_u32() instead of tpm_buf_append_name()
-	 */
-	for (i = 0; i < handles; i++) {
-		u32 handle = tpm_buf_read_u32(buf, &offset_s);
-
-		if (auth->name_h[i] != handle) {
-			dev_err(&chip->dev, "invalid handle 0x%08x\n", handle);
-			ret = -EIO;
-			goto err;
-		}
+	if (handles > AUTH_MAX_NAMES) {
+		ret = -EIO;
+		goto err;
 	}
-	/* point offset_s to the start of the sessions */
+	offset_s += handles * sizeof(u32);
+
 	val = tpm_buf_read_u32(buf, &offset_s);
 	/* point offset_p to the start of the parameters */
 	offset_p = offset_s + val;
@@ -705,23 +589,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	/* ordinal is already BE */
 	sha256_update(&sctx, (u8 *)&head->ordinal, sizeof(head->ordinal));
 	/* add the handle names */
-	for (i = 0; i < handles; i++) {
-		enum tpm2_mso_type mso = tpm2_handle_mso(auth->name_h[i]);
-
-		if (mso == TPM2_MSO_PERSISTENT ||
-		    mso == TPM2_MSO_VOLATILE ||
-		    mso == TPM2_MSO_NVRAM) {
-			ret = name_size(auth->name[i]);
-			if (ret < 0)
-				goto err;
-
-			sha256_update(&sctx, auth->name[i], ret);
-		} else {
-			__be32 h = cpu_to_be32(auth->name_h[i]);
-
-			sha256_update(&sctx, (u8 *)&h, 4);
-		}
-	}
+	for (i = 0; i < handles; i++)
+		sha256_update(&sctx, auth->name[i], auth->name_size_tbl[i]);
 	if (offset_s != tpm_buf_length(buf))
 		sha256_update(&sctx, &buf->data[offset_s],
 			      tpm_buf_length(buf) - offset_s);
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index be042af1135d..4721a43eabf2 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -14,6 +14,7 @@
  * Device driver for TCG/TCPA TPM (trusted platform module).
  * Specifications at www.trustedcomputinggroup.org
  */
+
 #ifndef __LINUX_TPM_H__
 #define __LINUX_TPM_H__
 
@@ -307,7 +308,7 @@ static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 }
 
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name);
+			u32 handle, u8 *name, u16 name_size);
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 				 u8 attributes, u8 *passphrase,
 				 int passphraselen);
@@ -346,4 +347,6 @@ static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip,
 }
 #endif	/* CONFIG_TCG_TPM2_HMAC */
 
+int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
+
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 32d90a1f8357..c7e6801025c3 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -2,6 +2,7 @@
 /*
  * Copyright (C) 2004 IBM Corporation
  * Copyright (C) 2014 Intel Corporation
+ * Copyright (C) 2026 Opinsys Oy
  */
 
 #include <linux/asn1_encoder.h>
@@ -211,12 +212,14 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 		      struct trusted_key_options *options)
 {
 	struct trusted_key_tpm *private = options->private;
-	off_t offset = TPM_HEADER_SIZE;
-	struct tpm_buf *buf __free(kfree) = NULL;
 	struct tpm_buf *sized __free(kfree) = NULL;
+	struct tpm_buf *buf __free(kfree) = NULL;
+	u8 parent_name[TPM2_MAX_NAME_SIZE];
+	off_t offset = TPM_HEADER_SIZE;
+	u16 parent_name_size = 0;
 	int blob_len = 0;
-	int hash;
 	u32 flags;
+	int hash;
 	int rc;
 
 	hash = tpm2_find_hash_alg(private->hash);
@@ -230,6 +233,13 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, private->keyhandle, parent_name);
+		if (rc < 0)
+			goto out_put;
+		parent_name_size = rc;
+	}
+
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
 		goto out_put;
@@ -253,7 +263,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 
 	tpm_buf_init_sized(sized, TPM_BUFSIZE);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, NULL);
+	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		goto out;
 
@@ -356,15 +366,17 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 			 struct trusted_key_options *options,
 			 u32 *blob_handle)
 {
-	u8 *blob_ref __free(kfree) = NULL;
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf __free(kfree) = NULL;
+	u8 *decoded_blob __free(kfree) = NULL;
+	u8 parent_name[TPM2_MAX_NAME_SIZE];
+	u16 parent_name_size = 0;
 	unsigned int private_len;
 	unsigned int public_len;
 	unsigned int blob_len;
 	u8 *blob, *pub;
-	int rc;
 	u32 attrs;
+	int rc;
 
 	rc = tpm2_key_decode(payload, options, &blob, &blob_len);
 	if (rc) {
@@ -374,7 +386,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 		payload->old_format = 1;
 	} else {
 		/* Bind for cleanup: */
-		blob_ref = blob;
+		decoded_blob = blob;
 	}
 
 	/* new format carries keyhandle but old format doesn't */
@@ -412,6 +424,13 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (blob_len > payload->blob_len)
 		return -E2BIG;
 
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, private->keyhandle, parent_name);
+		if (rc < 0)
+			return rc;
+		parent_name_size = rc;
+	}
+
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
 		return rc;
@@ -425,7 +444,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, NULL);
+	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		return rc;
 
@@ -471,10 +490,19 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 {
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf __free(kfree) = NULL;
+	u8 blob_name[TPM2_MAX_NAME_SIZE];
+	u16 blob_name_size = 0;
 	u16 data_len;
 	u8 *data;
 	int rc;
 
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, blob_handle, blob_name);
+		if (rc < 0)
+			return rc;
+		blob_name_size = rc;
+	}
+
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
 		return rc;
@@ -488,7 +516,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 
-	rc = tpm_buf_append_name(chip, buf, blob_handle, NULL);
+	rc = tpm_buf_append_name(chip, buf, blob_handle, blob_name, blob_name_size);
 	if (rc)
 		return rc;
 
-- 
2.47.3

