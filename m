Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551599;
	b=HZLeCH4WQrbAMxPeTzEWpQEAHA25GcgMi32YUAxCnBWN4W5hlmNM4jACqMpNGKz03lrW
	 PgQaqY+9TKYYePcB2SUYeTieTNiqQb/M5ypVUdaW1hoodm8CxsM7TrMNNfgxGVATLe7dm
	 UeY301xYRStjOO93qmPHo81217QuFBYRhH+WUOJVR2xbXzz12MZ7P+2/LhQNfQS3Bxh+Q
	 X8COx4L8lN12Ep3ZMTopbJ0MnVUNaEmBI0oUGXIfhEm871UzMh8g//LJM4XC6pkc6nrDg
	 vAuaBtmVvKTiXAJtTIxoulyiDMVriLd4UvtbIsa/SiAqv1GYX2arzlIHW3R2axldMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iuVGddwifEByEP0GJ8k8cMuz73/o+09+Xm0Dup31sV8=;
	b=k3Z2Wp4uc1OOI/zpDS0GS3wv2m3TWqV4Lc3iINNzYBhUWoKuOXnUn20y+gw9nCj1pUbS
	 yOzkDkgbh/9HXVblTjdBAYfvmJB3XGicMU7DUwu81CnNh/UbAk2Q4hrXVkMtQw9avsql+
	 vdvXJovBoiBkalK8mb40KITpQOrrHG7kCRQwSweEN4wJOZNizKhBrdJ9jwpqYFPQtWxJj
	 iO8XqZOpTy8mb8M5YI2L3eNLIlQylmILqWbpVRWXxgfMYmL3yDLJ6hvSSc5o62hfHzyMZ
	 fzqndu81YPn7DOjNQgYvsac0fAt6st5f2uJulbINiKzqRxR1uHCXRrEq5oscF4o+BGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jALirYvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 736BC606A339;
	Thu, 17 Dec 2026 23:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jALirYvp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3B17A1F000D9;
	Thu, 17 Dec 2026 23:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551599;
	bh=iuVGddwifEByEP0GJ8k8cMuz73/o+09+Xm0Dup31sV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jALirYvp9FNvz/75fb128b3CozAbgOohbK5qcqp7VDi0q4v34e74RyJaU4TWQRYT/
	 uTiLjdtjnQMmgoVAlxwBnKXE/OceB2dhRMPj3iF3u4wO+j1oFrevFt2myPy1qYHd7t
	 D9e9+j8bbcTnTatIRDE2EGtpZz2FRLKlIfAa9ZFVxKuPKzhc4HNqncQL+KQjNNGeSk
	 Y9tOVMi3JFPN0leGLiQVA/SObp+6XajyjqtLEWQuR2iGdnNuNnk7ZSxeA3MhYBI4aW
	 C24SZErTnYNzBExtmYYP/WSbAHJvaUmRbuOiJbJ7c1JHhoVg4d48fvvVWDpwqJ9nP9
	 tcrMJjtXL+qAA==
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
Subject: [PATCH v5 32/38] KEYS: trusted: Size payloads for larger TPMKey policies
Date: Fri, 18 Dec 2026 01:51:00 +0200
Message-ID: <20261217235106.2732079-33-jarkko@kernel.org>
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

Eight SHA-512 PCR branches already need 512 bytes for their digests,
before the PolicyOR list or the sealed object. Allow 24 commands and
TPM blobs up to 2048 bytes. Allocate policy state on the first command.

Charge and allocate the loaded blob's size, with MAX_BLOB_SIZE as the
minimum. Reuse that capacity and quota on update. Encode the TPMKey in
the unused tail of the Create reply instead of allocating a page.

Keep the TPM options in a single allocation. Parse handles and PCR
indices directly into their 32-bit fields and share option processing
between seal and unseal.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 include/keys/trusted-type.h                   |   9 +-
 include/keys/trusted_tpm.h                    |  12 +-
 security/keys/trusted-keys/trusted_caam.c     |   2 +-
 security/keys/trusted-keys/trusted_core.c     | 270 +++++++-----------
 security/keys/trusted-keys/trusted_dcp.c      |   2 +-
 security/keys/trusted-keys/trusted_tee.c      |   8 +-
 security/keys/trusted-keys/trusted_tpm1.c     | 172 +++--------
 security/keys/trusted-keys/trusted_tpm2.c     | 146 ++++------
 .../keys/trusted-keys/trusted_tpm2_policy.c   |  19 +-
 .../keys/trusted-keys/trusted_tpm2_policy.h   |   2 +-
 10 files changed, 238 insertions(+), 404 deletions(-)

diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
index 13519b2967af..516d40001db0 100644
--- a/include/keys/trusted-type.h
+++ b/include/keys/trusted-type.h
@@ -31,15 +31,15 @@ struct trusted_key_payload {
 	struct rcu_head rcu;
 	unsigned int key_len;
 	unsigned int blob_len;
+	unsigned int blob_size;
 	unsigned char migratable;
 	unsigned char old_format;
-	unsigned char key[MAX_KEY_SIZE + 1];
-	unsigned char blob[MAX_BLOB_SIZE];
 	bool has_policy;
+	unsigned char key[MAX_KEY_SIZE + 1];
+	unsigned char blob[] __counted_by(blob_size);
 };
 
 struct trusted_key_options {
-	uint16_t keytype;
 	void *private;
 };
 
@@ -50,6 +50,9 @@ struct trusted_key_ops {
 	 */
 	unsigned char migratable;
 
+	/* Optional: Maximum size of a loaded blob, MAX_BLOB_SIZE if zero. */
+	unsigned int max_blob_size;
+
 	/* Initialize key interface. */
 	int (*init)(void);
 
diff --git a/include/keys/trusted_tpm.h b/include/keys/trusted_tpm.h
index e099cec33afb..3e997500e055 100644
--- a/include/keys/trusted_tpm.h
+++ b/include/keys/trusted_tpm.h
@@ -5,17 +5,21 @@
 
 #include <keys/trusted-type.h>
 
+/* Allow for eight SHA-512 PolicyOR branches and their digest list. */
+#define TPM_MAX_BLOB_SIZE	2048
+
 extern struct trusted_key_ops trusted_key_tpm_ops;
 
 struct trusted_key_tpm {
 	u32 keyhandle;
+	u16 keytype;
 	unsigned char keyauth[TPM_DIGEST_SIZE];
 	u32 blobauth_len;
 	unsigned char blobauth[TPM2_MAX_DIGEST_SIZE];
 	u32 pcrinfo_len;
 	unsigned char pcrinfo[MAX_PCRINFO_SIZE];
-	int pcrlock;
-	u32 hash;
+	u32 pcrlock;
+	enum hash_algo hash;
 	u32 policydigest_len;
 	unsigned char policydigest[MAX_DIGEST_SIZE];
 	u32 policyhandle;
@@ -23,9 +27,9 @@ struct trusted_key_tpm {
 
 int tpm2_seal_trusted(struct tpm_chip *chip,
 		      struct trusted_key_payload *payload,
-		      struct trusted_key_options *options);
+		      const struct trusted_key_tpm *private);
 int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
-			struct trusted_key_options *options);
+			struct trusted_key_tpm *private);
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_caam.c b/security/keys/trusted-keys/trusted_caam.c
index 33000d7bb1cc..071feb200822 100644
--- a/security/keys/trusted-keys/trusted_caam.c
+++ b/security/keys/trusted-keys/trusted_caam.c
@@ -97,7 +97,7 @@ static int trusted_caam_seal(struct trusted_key_payload *p, char *datablob)
 	int ret;
 	struct caam_blob_info info = {
 		.input  = p->key,  .input_len   = p->key_len,
-		.output = p->blob, .output_len  = MAX_BLOB_SIZE,
+		.output = p->blob, .output_len  = p->blob_size,
 		.key_mod = KEYMOD, .key_mod_len = sizeof(KEYMOD) - 1,
 	};
 
diff --git a/security/keys/trusted-keys/trusted_core.c b/security/keys/trusted-keys/trusted_core.c
index 5603718526db..fe8da12b690e 100644
--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -2,6 +2,7 @@
 /*
  * Copyright (C) 2010 IBM Corporation
  * Copyright (c) 2019-2021, Linaro Limited
+ * Copyright (C) 2026 Opinsys Oy
  *
  * See Documentation/security/keys/trusted-encrypted.rst
  */
@@ -66,165 +67,138 @@ DEFINE_STATIC_CALL_NULL(trusted_key_get_random,
 			*trusted_key_sources[0].ops->get_random);
 static void (*trusted_key_exit)(void);
 static unsigned char migratable __ro_after_init;
+static unsigned int max_blob_size __ro_after_init;
 
-enum {
-	Opt_err,
-	Opt_new, Opt_load, Opt_update,
+enum trusted_key_cmd {
+	OPT_ERR,
+	OPT_NEW,
+	OPT_LOAD,
+	OPT_UPDATE,
 };
 
 static const match_table_t key_tokens = {
-	{Opt_new, "new"},
-	{Opt_load, "load"},
-	{Opt_update, "update"},
-	{Opt_err, NULL}
+	{ OPT_NEW, "new" },
+	{ OPT_LOAD, "load" },
+	{ OPT_UPDATE, "update" },
+	{ OPT_ERR, NULL },
 };
 
-/*
- * datablob_parse - parse the keyctl data and fill in the
- *                  payload structure
- *
- * On success returns 0, otherwise -EINVAL.
- */
-static int datablob_parse(char **datablob, struct trusted_key_payload *p)
+struct trusted_key_args {
+	enum trusted_key_cmd cmd;
+	unsigned int key_len;
+	unsigned int blob_len;
+	const char *blob;
+};
+
+/* Leave *datablob pointing at the backend-specific options. */
+static int datablob_parse(char **datablob, bool update,
+			  struct trusted_key_args *args)
 {
-	substring_t args[MAX_OPT_ARGS];
-	long keylen;
-	int ret = -EINVAL;
-	int key_cmd;
+	substring_t matches[MAX_OPT_ARGS];
 	char *c;
 
-	/* main command */
 	c = strsep(datablob, " \t");
 	if (!c)
 		return -EINVAL;
-	key_cmd = match_token(c, key_tokens, args);
-	switch (key_cmd) {
-	case Opt_new:
-		/* first argument is key size */
+	args->cmd = match_token(c, key_tokens, matches);
+	if (update)
+		return args->cmd == OPT_UPDATE ? 0 : -EINVAL;
+
+	switch (args->cmd) {
+	case OPT_NEW:
 		c = strsep(datablob, " \t");
-		if (!c)
+		if (!c || kstrtouint(c, 10, &args->key_len) ||
+		    args->key_len < MIN_KEY_SIZE || args->key_len > MAX_KEY_SIZE)
 			return -EINVAL;
-		ret = kstrtol(c, 10, &keylen);
-		if (ret < 0 || keylen < MIN_KEY_SIZE || keylen > MAX_KEY_SIZE)
-			return -EINVAL;
-		p->key_len = keylen;
-		ret = Opt_new;
 		break;
-	case Opt_load:
-		/* first argument is sealed blob */
-		c = strsep(datablob, " \t");
-		if (!c)
+	case OPT_LOAD:
+		args->blob = strsep(datablob, " \t");
+		if (!args->blob)
 			return -EINVAL;
-		p->blob_len = strlen(c) / 2;
-		if (p->blob_len > MAX_BLOB_SIZE)
+		args->blob_len = strlen(args->blob) / 2;
+		if (args->blob_len > max_blob_size)
 			return -EINVAL;
-		ret = hex2bin(p->blob, c, p->blob_len);
-		if (ret < 0)
-			return -EINVAL;
-		ret = Opt_load;
 		break;
-	case Opt_update:
-		ret = Opt_update;
-		break;
-	case Opt_err:
+	default:
 		return -EINVAL;
 	}
-	return ret;
-}
-
-static struct trusted_key_payload *trusted_payload_alloc(struct key *key)
-{
-	struct trusted_key_payload *p = NULL;
-	int ret;
-
-	ret = key_payload_reserve(key, sizeof(*p));
-	if (ret < 0)
-		goto err;
-	p = kzalloc_obj(*p);
-	if (!p)
-		goto err;
-
-	p->migratable = migratable;
-err:
-	return p;
+	return 0;
 }
 
-/*
- * trusted_instantiate - create a new trusted key
- *
- * Unseal an existing trusted blob or, for a new key, get a
- * random key, then seal and create a trusted key-type key,
- * adding it to the specified keyring.
- *
- * On success, return 0. Otherwise return errno.
- */
-static int trusted_instantiate(struct key *key,
-			       struct key_preparsed_payload *prep)
+static int trusted_set_payload(struct key *key, struct key_preparsed_payload *prep,
+			       const struct trusted_key_payload *old)
 {
-	struct trusted_key_payload *payload = NULL;
+	struct trusted_key_args args = {};
 	size_t datalen = prep->datalen;
-	char *datablob, *orig_datablob;
-	int ret = 0;
-	int key_cmd;
-	size_t key_len;
+	unsigned int blob_size;
+	int ret;
 
 	if (datalen == 0 || datalen > 32767 || !prep->data)
 		return -EINVAL;
 
-	orig_datablob = datablob = kmalloc(datalen + 1, GFP_KERNEL);
-	if (!datablob)
+	char *data __free(kfree_sensitive) = kmemdup_nul(prep->data, datalen, GFP_KERNEL);
+	char *datablob = data;
+
+	if (!data)
 		return -ENOMEM;
-	memcpy(datablob, prep->data, datalen);
-	datablob[datalen] = '\0';
 
-	payload = trusted_payload_alloc(key);
-	if (!payload) {
-		ret = -ENOMEM;
-		goto out;
+	ret = datablob_parse(&datablob, !!old, &args);
+	if (ret)
+		return ret;
+
+	/* Updates reuse the original capacity and quota charge. */
+	blob_size = old ? old->blob_size : max(args.blob_len, MAX_BLOB_SIZE);
+	if (!old) {
+		ret = key_payload_reserve(key, struct_size_t(struct trusted_key_payload,
+							     blob, blob_size));
+		if (ret)
+			return ret;
 	}
 
-	key_cmd = datablob_parse(&datablob, payload);
-	if (key_cmd < 0) {
-		ret = key_cmd;
-		goto out;
-	}
+	struct trusted_key_payload *payload __free(kfree_sensitive) =
+		kzalloc_flex(*payload, blob, blob_size);
+	if (!payload)
+		return -ENOMEM;
 
-	dump_payload(payload);
+	payload->blob_size = blob_size;
+	payload->migratable = old ? old->migratable : migratable;
+	if (old) {
+		payload->key_len = old->key_len;
+		memcpy(payload->key, old->key, old->key_len);
+	} else if (args.cmd == OPT_NEW) {
+		payload->key_len = args.key_len;
+		ret = static_call(trusted_key_get_random)(payload->key, payload->key_len);
+		if (ret < 0)
+			return ret;
+		if (ret != payload->key_len) {
+			pr_info("key_create failed (%d)\n", ret);
+			return -EIO;
+		}
+	}
 
-	switch (key_cmd) {
-	case Opt_load:
+	if (args.cmd == OPT_LOAD) {
+		payload->blob_len = args.blob_len;
+		if (hex2bin(payload->blob, args.blob, args.blob_len))
+			return -EINVAL;
+		dump_payload(payload);
 		ret = static_call(trusted_key_unseal)(payload, datablob);
 		dump_payload(payload);
 		if (ret < 0)
 			pr_info("key_unseal failed (%d)\n", ret);
-		break;
-	case Opt_new:
-		key_len = payload->key_len;
-		ret = static_call(trusted_key_get_random)(payload->key,
-							  key_len);
-		if (ret < 0)
-			goto out;
-
-		if (ret != key_len) {
-			pr_info("key_create failed (%d)\n", ret);
-			ret = -EIO;
-			goto out;
-		}
-
+	} else {
 		ret = static_call(trusted_key_seal)(payload, datablob);
 		if (ret < 0)
 			pr_info("key_seal failed (%d)\n", ret);
-		break;
-	default:
-		ret = -EINVAL;
 	}
-out:
-	kfree_sensitive(orig_datablob);
-	if (!ret)
-		rcu_assign_keypointer(key, payload);
-	else
-		kfree_sensitive(payload);
-	return ret;
+	if (ret)
+		return ret;
+	rcu_assign_keypointer(key, no_free_ptr(payload));
+	return 0;
+}
+
+static int trusted_instantiate(struct key *key, struct key_preparsed_payload *prep)
+{
+	return trusted_set_payload(key, prep, NULL);
 }
 
 static void trusted_rcu_free(struct rcu_head *rcu)
@@ -241,58 +215,20 @@ static void trusted_rcu_free(struct rcu_head *rcu)
 static int trusted_update(struct key *key, struct key_preparsed_payload *prep)
 {
 	struct trusted_key_payload *p;
-	struct trusted_key_payload *new_p;
-	size_t datalen = prep->datalen;
-	char *datablob, *orig_datablob;
-	int ret = 0;
+	int ret;
 
 	if (key_is_negative(key))
 		return -ENOKEY;
-	p = key->payload.data[0];
+	p = dereference_key_locked(key);
 	if (p->has_policy)
 		return -EOPNOTSUPP;
 	if (!p->migratable)
 		return -EPERM;
-	if (datalen == 0 || datalen > 32767 || !prep->data)
-		return -EINVAL;
-
-	orig_datablob = datablob = kmalloc(datalen + 1, GFP_KERNEL);
-	if (!datablob)
-		return -ENOMEM;
-
-	new_p = trusted_payload_alloc(key);
-	if (!new_p) {
-		ret = -ENOMEM;
-		goto out;
-	}
 
-	memcpy(datablob, prep->data, datalen);
-	datablob[datalen] = '\0';
-	ret = datablob_parse(&datablob, new_p);
-	if (ret != Opt_update) {
-		ret = -EINVAL;
-		kfree_sensitive(new_p);
-		goto out;
-	}
-
-	/* copy old key values, and reseal with new pcrs */
-	new_p->migratable = p->migratable;
-	new_p->key_len = p->key_len;
-	memcpy(new_p->key, p->key, p->key_len);
 	dump_payload(p);
-	dump_payload(new_p);
-
-	ret = static_call(trusted_key_seal)(new_p, datablob);
-	if (ret < 0) {
-		pr_info("key_seal failed (%d)\n", ret);
-		kfree_sensitive(new_p);
-		goto out;
-	}
-
-	rcu_assign_keypointer(key, new_p);
-	call_rcu(&p->rcu, trusted_rcu_free);
-out:
-	kfree_sensitive(orig_datablob);
+	ret = trusted_set_payload(key, prep, p);
+	if (!ret)
+		call_rcu(&p->rcu, trusted_rcu_free);
 	return ret;
 }
 
@@ -303,19 +239,13 @@ static int trusted_update(struct key *key, struct key_preparsed_payload *prep)
 static long trusted_read(const struct key *key, char *buffer,
 			 size_t buflen)
 {
-	const struct trusted_key_payload *p;
-	char *bufp;
-	int i;
+	const struct trusted_key_payload *p = dereference_key_locked(key);
 
-	p = dereference_key_locked(key);
 	if (!p)
 		return -EINVAL;
 
-	if (buffer && buflen >= 2 * p->blob_len) {
-		bufp = buffer;
-		for (i = 0; i < p->blob_len; i++)
-			bufp = hex_byte_pack(bufp, p->blob[i]);
-	}
+	if (buffer && buflen >= 2 * p->blob_len)
+		bin2hex(buffer, p->blob, p->blob_len);
 	return 2 * p->blob_len;
 }
 
@@ -379,6 +309,8 @@ static int __init init_trusted(void)
 		static_call_update(trusted_key_unseal, trusted_key_sources[i].ops->unseal);
 		static_call_update(trusted_key_get_random, get_random);
 		migratable = trusted_key_sources[i].ops->migratable;
+		max_blob_size = trusted_key_sources[i].ops->max_blob_size ?:
+				MAX_BLOB_SIZE;
 
 		ret = trusted_key_sources[i].ops->init();
 		if (!ret) {
diff --git a/security/keys/trusted-keys/trusted_dcp.c b/security/keys/trusted-keys/trusted_dcp.c
index c078adebe190..d4747330fb65 100644
--- a/security/keys/trusted-keys/trusted_dcp.c
+++ b/security/keys/trusted-keys/trusted_dcp.c
@@ -205,7 +205,7 @@ static int trusted_dcp_seal(struct trusted_key_payload *p, char *datablob)
 	u8 *plain_blob_key;
 
 	blen = calc_blob_len(p->key_len);
-	if (blen > MAX_BLOB_SIZE)
+	if (blen > p->blob_size)
 		return -E2BIG;
 
 	plain_blob_key = kmalloc(AES_KEYSIZE_128, GFP_KERNEL);
diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/trusted-keys/trusted_tee.c
index 87ea549f7f0b..b669adab9f5c 100644
--- a/security/keys/trusted-keys/trusted_tee.c
+++ b/security/keys/trusted-keys/trusted_tee.c
@@ -79,8 +79,7 @@ static int trusted_tee_seal(struct trusted_key_payload *p, char *datablob)
 	memset(&inv_arg, 0, sizeof(inv_arg));
 	memset(&param, 0, sizeof(param));
 
-	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key,
-					      sizeof(p->key) + sizeof(p->blob));
+	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key, sizeof(p->key) + p->blob_size);
 	if (IS_ERR(reg_shm)) {
 		dev_err(pvt_data.dev, "shm register failed\n");
 		ret = PTR_ERR(reg_shm);
@@ -97,7 +96,7 @@ static int trusted_tee_seal(struct trusted_key_payload *p, char *datablob)
 	param[0].u.memref.shm_offs = 0;
 	param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
 	param[1].u.memref.shm = reg_shm;
-	param[1].u.memref.size = sizeof(p->blob);
+	param[1].u.memref.size = p->blob_size;
 	param[1].u.memref.shm_offs = sizeof(p->key);
 
 	ret = tee_client_invoke_func(pvt_data.ctx, &inv_arg, param);
@@ -134,8 +133,7 @@ static int trusted_tee_unseal(struct trusted_key_payload *p, char *datablob)
 	memset(&inv_arg, 0, sizeof(inv_arg));
 	memset(&param, 0, sizeof(param));
 
-	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key,
-					      sizeof(p->key) + sizeof(p->blob));
+	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key, sizeof(p->key) + p->blob_size);
 	if (IS_ERR(reg_shm)) {
 		dev_err(pvt_data.dev, "shm register failed\n");
 		ret = PTR_ERR(reg_shm);
diff --git a/security/keys/trusted-keys/trusted_tpm1.c b/security/keys/trusted-keys/trusted_tpm1.c
index 0e1b568fdeef..7122fef1a29b 100644
--- a/security/keys/trusted-keys/trusted_tpm1.c
+++ b/security/keys/trusted-keys/trusted_tpm1.c
@@ -46,17 +46,15 @@ enum {
 };
 
 #ifdef CONFIG_TRUSTED_KEYS_DEBUG
-static inline void dump_options(struct trusted_key_options *o)
+static inline void dump_options(const struct trusted_key_tpm *private)
 {
-	struct trusted_key_tpm *private = o->private;
-
 	if (!trusted_debug)
 		return;
 
-	pr_debug("sealing key type %d\n", o->keytype);
+	pr_debug("sealing key type %u\n", private->keytype);
 	pr_debug("sealing key handle %0X\n", private->keyhandle);
-	pr_debug("pcrlock %d\n", private->pcrlock);
-	pr_debug("pcrinfo %d\n", private->pcrinfo_len);
+	pr_debug("pcrlock %u\n", private->pcrlock);
+	pr_debug("pcrinfo %u\n", private->pcrinfo_len);
 	print_hex_dump_debug("pcrinfo ", DUMP_PREFIX_NONE,
 			     16, 1, private->pcrinfo, private->pcrinfo_len, 0);
 }
@@ -87,7 +85,7 @@ static inline void dump_tpm_buf(unsigned char *buf)
 	print_hex_dump_debug("", DUMP_PREFIX_NONE, 16, 1, buf, len, 0);
 }
 #else
-static inline void dump_options(struct trusted_key_options *o)
+static inline void dump_options(const struct trusted_key_tpm *private)
 {
 }
 
@@ -332,7 +330,7 @@ static int trusted_tpm_send(const char *desc)
  * Prevents a trusted key that is sealed to PCRs from being accessed.
  * This uses the tpm driver's extend function.
  */
-static int pcrlock(const int pcrnum)
+static int pcrlock(u32 pcrnum)
 {
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
@@ -628,15 +626,14 @@ static int tpm_unseal(struct tpm_buf *tb,
  * Have the TPM seal(encrypt) the symmetric key
  */
 static int key_seal(struct trusted_key_payload *p,
-		    struct trusted_key_options *o)
+		    const struct trusted_key_tpm *private)
 {
-	struct trusted_key_tpm *private = o->private;
 	int ret;
 
 	/* include migratable flag at end of sealed key */
 	p->key[p->key_len] = p->migratable;
 
-	ret = tpm_seal(tpm_chip_buf(chip), o->keytype, private->keyhandle,
+	ret = tpm_seal(tpm_chip_buf(chip), private->keytype, private->keyhandle,
 		       private->keyauth, p->key, p->key_len + 1, p->blob, &p->blob_len,
 		       private->blobauth, private->pcrinfo, private->pcrinfo_len);
 	if (ret < 0)
@@ -649,9 +646,8 @@ static int key_seal(struct trusted_key_payload *p,
  * Have the TPM unseal(decrypt) the symmetric key
  */
 static int key_unseal(struct trusted_key_payload *p,
-		      struct trusted_key_options *o)
+		      const struct trusted_key_tpm *private)
 {
-	struct trusted_key_tpm *private = o->private;
 	int ret;
 
 	ret = tpm_unseal(tpm_chip_buf(chip), private->keyhandle, private->keyauth,
@@ -689,26 +685,23 @@ static const match_table_t key_tokens = {
 
 /* can have zero or more token= options */
 static int getoptions(char *c, struct trusted_key_payload *pay,
-		      struct trusted_key_options *opt, bool is_tpm2)
+		      struct trusted_key_tpm *private, bool is_tpm2)
 {
-	struct trusted_key_tpm *private = opt->private;
 	substring_t args[MAX_OPT_ARGS];
-	char *p = c;
+	char *p;
 	int token;
 	int res;
-	unsigned long handle;
-	unsigned long lock;
 	unsigned long token_mask = 0;
 	unsigned int digest_len;
-	int i;
 
 	private->hash = is_tpm2 ? HASH_ALGO_SHA256 : HASH_ALGO_SHA1;
-
-	if (!c)
-		return 0;
+	if (!is_tpm2) {
+		private->keytype = SRK_keytype;
+		private->keyhandle = SRKHANDLE;
+	}
 
 	while ((p = strsep(&c, " \t"))) {
-		if (*p == '\0' || *p == ' ' || *p == '\t')
+		if (!*p)
 			continue;
 		token = match_token(p, key_tokens, args);
 		if (test_and_set_bit(token, &token_mask))
@@ -725,11 +718,9 @@ static int getoptions(char *c, struct trusted_key_payload *pay,
 				return -EINVAL;
 			break;
 		case Opt_keyhandle:
-			res = kstrtoul(args[0].from, 16, &handle);
-			if (res < 0)
+			if (kstrtou32(args[0].from, 16, &private->keyhandle))
 				return -EINVAL;
-			opt->keytype = SEAL_keytype;
-			private->keyhandle = handle;
+			private->keytype = SEAL_keytype;
 			break;
 		case Opt_keyauth:
 			if (strlen(args[0].from) != 2 * SHA1_DIGEST_SIZE)
@@ -772,26 +763,20 @@ static int getoptions(char *c, struct trusted_key_payload *pay,
 				return -EINVAL;
 			break;
 		case Opt_pcrlock:
-			res = kstrtoul(args[0].from, 10, &lock);
-			if (res < 0)
+			if (kstrtou32(args[0].from, 10, &private->pcrlock))
 				return -EINVAL;
-			private->pcrlock = lock;
 			break;
 		case Opt_hash:
 			if (test_bit(Opt_policydigest, &token_mask))
 				return -EINVAL;
-			for (i = 0; i < HASH_ALGO__LAST; i++) {
-				if (!strcmp(args[0].from, hash_algo_name[i])) {
-					private->hash = i;
-					break;
-				}
-			}
-			if (i == HASH_ALGO__LAST)
-				return -EINVAL;
-			if (!is_tpm2 && i != HASH_ALGO_SHA1) {
+			res = match_string(hash_algo_name, HASH_ALGO__LAST, args[0].from);
+			if (res < 0)
+				return res;
+			if (!is_tpm2 && res != HASH_ALGO_SHA1) {
 				pr_info("TPM 1.x only supports SHA-1.\n");
 				return -EINVAL;
 			}
+			private->hash = res;
 			break;
 		case Opt_policydigest:
 			digest_len = hash_digest_size[private->hash];
@@ -807,10 +792,8 @@ static int getoptions(char *c, struct trusted_key_payload *pay,
 		case Opt_policyhandle:
 			if (!is_tpm2)
 				return -EINVAL;
-			res = kstrtoul(args[0].from, 16, &handle);
-			if (res < 0)
+			if (kstrtou32(args[0].from, 16, &private->policyhandle))
 				return -EINVAL;
-			private->policyhandle = handle;
 			break;
 		default:
 			return -EINVAL;
@@ -819,116 +802,52 @@ static int getoptions(char *c, struct trusted_key_payload *pay,
 	return 0;
 }
 
-static struct trusted_key_options *trusted_options_alloc(bool is_tpm2)
+static int trusted_tpm_crypt(struct trusted_key_payload *p, char *datablob, bool seal)
 {
-	struct trusted_key_tpm *private;
-	struct trusted_key_options *options;
-
-	options = kzalloc_obj(*options);
-	if (options) {
-		/* set any non-zero defaults */
-		options->keytype = SRK_keytype;
-
-		private = kzalloc_obj(*private);
-		if (!private) {
-			kfree_sensitive(options);
-			options = NULL;
-		} else {
-			if (!is_tpm2)
-				private->keyhandle = SRKHANDLE;
-			options->private = private;
-		}
-	}
-	return options;
-}
-
-static int trusted_tpm_seal(struct trusted_key_payload *p, char *datablob)
-{
-	struct trusted_key_options *options __free(kfree_sensitive) = NULL;
-	struct trusted_key_tpm *private __free(kfree_sensitive) = NULL;
-	int ret = 0;
-	int tpm2;
+	struct trusted_key_tpm *options __free(kfree_sensitive) = NULL;
+	int tpm2 = tpm_is_tpm2(chip);
+	int ret;
 
-	tpm2 = tpm_is_tpm2(chip);
 	if (tpm2 < 0)
 		return tpm2;
 
-	options = trusted_options_alloc(tpm2);
+	options = kzalloc_obj(*options);
 	if (!options)
 		return -ENOMEM;
 
-	private = options->private;
-
 	ret = getoptions(datablob, p, options, tpm2);
-	if (ret < 0)
+	if (ret)
 		return ret;
 	dump_options(options);
 
-	if (!private->keyhandle && !tpm2)
+	if (!tpm2 && !options->keyhandle)
 		return -EINVAL;
 
-	if (tpm2)
-		ret = tpm2_seal_trusted(chip, p, options);
+	if (seal)
+		ret = tpm2 ? tpm2_seal_trusted(chip, p, options) : key_seal(p, options);
 	else
-		ret = key_seal(p, options);
+		ret = tpm2 ? tpm2_unseal_trusted(chip, p, options) : key_unseal(p, options);
 	if (ret < 0) {
-		pr_info("key_seal failed (%d)\n", ret);
+		pr_info("key_%s failed (%d)\n", seal ? "seal" : "unseal", ret);
 		return ret;
 	}
 
-	if (private->pcrlock) {
-		ret = pcrlock(private->pcrlock);
-		if (ret < 0) {
+	if (options->pcrlock) {
+		ret = pcrlock(options->pcrlock);
+		if (ret < 0)
 			pr_info("pcrlock failed (%d)\n", ret);
-			return ret;
-		}
 	}
-
 	return ret;
 }
 
-static int trusted_tpm_unseal(struct trusted_key_payload *p, char *datablob)
+static int trusted_tpm_seal(struct trusted_key_payload *p, char *datablob)
 {
-	struct trusted_key_options *options __free(kfree_sensitive) = NULL;
-	struct trusted_key_tpm *private __free(kfree_sensitive) = NULL;
-	int ret = 0;
-	int tpm2;
-
-	tpm2 = tpm_is_tpm2(chip);
-	if (tpm2 < 0)
-		return tpm2;
-
-	options = trusted_options_alloc(tpm2);
-	if (!options)
-		return -ENOMEM;
-	private = options->private;
-
-	ret = getoptions(datablob, p, options, tpm2);
-	if (ret < 0)
-		return ret;
-	dump_options(options);
-
-	if (!private->keyhandle && !tpm2)
-		return -EINVAL;
-
-	if (tpm2)
-		ret = tpm2_unseal_trusted(chip, p, options);
-	else
-		ret = key_unseal(p, options);
-	if (ret < 0) {
-		pr_info("key_unseal failed (%d)\n", ret);
-		return ret;
-	}
-
-	if (private->pcrlock) {
-		ret = pcrlock(private->pcrlock);
-		if (ret < 0) {
-			pr_info("pcrlock failed (%d)\n", ret);
-			return ret;
-		}
-	}
+	return trusted_tpm_crypt(p, datablob, true);
+}
 
-	return ret;
+static int trusted_tpm_unseal(struct trusted_key_payload *p, char *datablob)
+{
+	return trusted_tpm_crypt(p, datablob, false);
 }
 
 static int trusted_tpm_get_random(unsigned char *key, size_t key_len)
@@ -983,6 +902,7 @@ static void trusted_tpm_exit(void)
 
 struct trusted_key_ops trusted_key_tpm_ops = {
 	.migratable = 1, /* migratable by default */
+	.max_blob_size = TPM_MAX_BLOB_SIZE,
 	.init = trusted_tpm_init,
 	.seal = trusted_tpm_seal,
 	.unseal = trusted_tpm_unseal,
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 5a22cc52256c..eac99cce75c5 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -43,66 +43,51 @@ static int tpm2_key_parse_blob(struct tpm2_key_context *ctx, const u8 *blob,
 }
 
 static int tpm2_key_encode(struct trusted_key_payload *payload,
-			   struct trusted_key_options *options,
-			   const u8 *src, u32 len)
+			   const struct trusted_key_tpm *private,
+			   struct tpm_buf *buf)
 {
-	struct trusted_key_tpm *private = options->private;
-	const int SCRATCH_SIZE = PAGE_SIZE;
-	u8 *scratch __free(kfree) = NULL;
 	struct tpm2_key_context ctx;
-	u8 *work, *work1;
-	u8 *end_work;
+	off_t offset = TPM_HEADER_SIZE;
+	u8 *end = buf->data + sizeof(buf->data);
+	u8 *body, *work;
+	u32 size;
 	int ret;
 
-	ret = tpm2_key_parse_blob(&ctx, src, len);
+	if (!tpm_buf_read_u32(buf, &offset, &size))
+		return -EIO;
+	if (size > buf->length - offset)
+		return -EFAULT;
+
+	ret = tpm2_key_parse_blob(&ctx, buf->data + offset, size);
 	if (ret)
 		return ret == -E2BIG ? -EIO : ret;
 
-	scratch = kmalloc(SCRATCH_SIZE, GFP_KERNEL);
-	if (!scratch)
-		return -ENOMEM;
+	/* Only outPrivate and outPublic are needed from the verified reply. */
+	body = buf->data + offset + ctx.priv_len + ctx.pub_len;
+	work = asn1_encode_oid(body, end, tpm2key_oid, asn1_oid_len(tpm2key_oid));
 
-	work = scratch;
-	end_work = scratch + SCRATCH_SIZE;
+	if (!private->blobauth_len) {
+		u8 empty_auth[3], *p;
 
-	work = asn1_encode_oid(work, end_work, tpm2key_oid,
-			       asn1_oid_len(tpm2key_oid));
-
-	if (private->blobauth_len == 0) {
-		unsigned char bool[3], *w = bool;
-		/* tag 0 is emptyAuth */
-		w = asn1_encode_boolean(w, w + sizeof(bool), true);
-		if (WARN(IS_ERR(w), "BUG: Boolean failed to encode"))
-			return PTR_ERR(w);
-
-		work = asn1_encode_tag(work, end_work, 0, bool, w - bool);
+		p = asn1_encode_boolean(empty_auth, empty_auth + sizeof(empty_auth), true);
+		if (IS_ERR(p))
+			return PTR_ERR(p);
+		work = asn1_encode_tag(work, end, 0, empty_auth, p - empty_auth);
 	}
 
-	/*
-	 * Assume both octet strings will encode to a 2 byte definite length
-	 *
-	 * Note: For a well behaved TPM, this warning should never
-	 * trigger, so if it does there's something nefarious going on
-	 */
-	if (WARN(work - scratch + ctx.pub_len + ctx.priv_len + 14 > SCRATCH_SIZE,
-		 "BUG: scratch buffer is too small")) {
-		return -EINVAL;
-	}
+	work = asn1_encode_integer(work, end, private->keyhandle);
+	work = asn1_encode_octet_string(work, end, ctx.pub, ctx.pub_len);
+	work = asn1_encode_octet_string(work, end, ctx.priv, ctx.priv_len);
+	if (IS_ERR(work))
+		return PTR_ERR(work);
 
-	work = asn1_encode_integer(work, end_work, private->keyhandle);
-	work = asn1_encode_octet_string(work, end_work, ctx.pub, ctx.pub_len);
-	work = asn1_encode_octet_string(work, end_work, ctx.priv, ctx.priv_len);
-
-	work1 = payload->blob;
-	work1 = asn1_encode_sequence(work1, work1 + sizeof(payload->blob),
-				     scratch, work - scratch);
-	if (IS_ERR(work1)) {
-		ret = PTR_ERR(work1);
-		pr_err("BUG: ASN.1 encoder failed with %d\n", ret);
-		return ret;
-	}
+	work = asn1_encode_sequence(payload->blob, payload->blob + payload->blob_size,
+				    body, work - body);
+	if (IS_ERR(work))
+		return PTR_ERR(work);
 
-	return work1 - payload->blob;
+	payload->blob_len = work - payload->blob;
+	return 0;
 }
 
 static int tpm2_key_decode(struct trusted_key_payload *payload,
@@ -142,7 +127,7 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	attrs = get_unaligned_be32(ctx->pub + 3 * sizeof(u16));
 	payload->migratable = (attrs & fixed) != fixed;
 
-	if (ctx->policy->count) {
+	if (ctx->policy) {
 		if (private->policyhandle)
 			return -EINVAL;
 		return tpm2_policy_verify(ctx);
@@ -284,21 +269,17 @@ static int tpm2_prepare_parent(struct tpm_chip *chip,
  *
  * @chip: TPM chip to use
  * @payload: the key data in clear and encrypted form
- * @options: authentication values and other options
+ * @private: authentication values and other options
  *
  * Return: 0 on success or a negative error code.
  */
 int tpm2_seal_trusted(struct tpm_chip *chip,
 		      struct trusted_key_payload *payload,
-		      struct trusted_key_options *options)
+		      const struct trusted_key_tpm *private)
 {
-	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	off_t offset = TPM_HEADER_SIZE;
 	u32 primary;
-	int blob_len = 0;
 	u32 flags;
-	u32 size;
 	int hash;
 	int rc;
 
@@ -350,28 +331,11 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	/* creation PCR */
 	tpm_buf_append_u32(buf, 0);
 
-	rc = tpm_transmit_cmd(chip, 4, "TPM2_Create");
-	if (rc)
-		goto out;
-
-	if (!tpm_buf_read_u32(buf, &offset, &size)) {
-		rc = -EIO;
-		goto out;
-	}
-
-	if (buf->length - offset < size) {
-		rc = -EFAULT;
-		goto out;
-	}
-
-	blob_len = tpm2_key_encode(payload, options, &buf->data[offset], size);
-	if (blob_len < 0)
-		rc = blob_len;
-
-out:
+	rc = tpm_transmit_cmd(chip, sizeof(u32), "TPM2_Create");
 	if (!rc)
-		payload->blob_len = blob_len;
+		rc = tpm2_key_encode(payload, private, buf);
 
+out:
 	if (primary)
 		tpm2_flush_context(chip, primary);
 	tpm_put_ops(chip);
@@ -430,7 +394,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 		goto out;
 	}
 
-	if (!tpm2_integrity_enabled(chip) && !ctx->policy->auth_value)
+	if (!tpm2_integrity_enabled(chip) && (!ctx->policy || !ctx->policy->auth_value))
 		goto out;
 
 	name_alg = get_unaligned_be16(ctx->pub + 2 * sizeof(u16));
@@ -467,15 +431,15 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 {
 	unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
 	const struct tpm2_policy *policy = ctx->policy;
+	bool auth_value = policy && policy->auth_value;
 	u32 policy_handle = private->policyhandle;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	const u8 *data;
 	u16 data_len;
 	int rc;
 
-	if (policy->count) {
-		rc = tpm2_start_policy_session(chip, policy->auth_value,
-					       policy->hash_alg, &policy_handle);
+	if (policy) {
+		rc = tpm2_start_policy_session(chip, auth_value, policy->hash_alg, &policy_handle);
 		if (rc)
 			return rc;
 		rc = tpm2_policy_run(chip, policy, policy_handle);
@@ -483,29 +447,30 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			goto out_session;
 	}
 
-	if (!policy->auth_value) {
+	if (!auth_value) {
 		rc = tpm2_start_auth_session(chip);
 		if (rc)
 			goto out_session;
 	}
+
 	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 	rc = tpm_buf_append_name(chip, ctx->handle, ctx->name, ctx->name_size);
 	if (rc)
 		goto out_session;
 
-	if (policy->auth_value || !policy_handle) {
+	if (auth_value || !policy_handle) {
 		u8 attrs = tpm2_integrity_enabled(chip) ? TPM2_SA_ENCRYPT : 0;
 
 		tpm_buf_append_hmac_session(chip, attrs, private->blobauth,
 					    private->blobauth_len);
 	} else {
 		/* Only external policy sessions can use PolicyPassword. */
-		unsigned int len = policy->count ? 0 : private->blobauth_len;
+		unsigned int len = policy ? 0 : private->blobauth_len;
 
 		tpm_buf_append_u32(buf, 9 + len);
 		tpm_buf_append_u32(buf, policy_handle);
 		tpm_buf_append_u16(buf, 0);
-		tpm_buf_append_u8(buf, policy->count ? TPM2_SA_CONTINUE_SESSION : 0);
+		tpm_buf_append_u8(buf, policy ? TPM2_SA_CONTINUE_SESSION : 0);
 		tpm_buf_append_u16(buf, len);
 		tpm_buf_append(buf, private->blobauth, len);
 
@@ -531,35 +496,34 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	}
 	memcpy(payload->key, data, data_len);
 	payload->key_len = data_len;
-	payload->has_policy = policy->count != 0;
+	payload->has_policy = !!policy;
 
 out_session:
-	if (policy->auth_value)
+	if (auth_value)
 		tpm2_end_auth_session(chip);
-	else if (policy->count)
+	else if (policy)
 		tpm2_flush_context(chip, policy_handle);
 	return tpm_ret_to_err(rc);
 }
 
+DEFINE_FREE(tpm2_key_context, struct tpm2_key_context, kfree(_T.policy))
+
 /**
  * tpm2_unseal_trusted() - unseal the payload of a trusted key
  *
  * @chip: TPM chip to use
  * @payload: the key data in clear and encrypted form
- * @options: authentication values and other options
+ * @private: authentication values and other options
  *
  * Return: 0 on success or a negative error code.
  */
 int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
-			struct trusted_key_options *options)
+			struct trusted_key_tpm *private)
 {
-	struct trusted_key_tpm *private = options->private;
-	struct tpm2_key_context ctx = {};
-	struct tpm2_policy policy = {};
+	struct tpm2_key_context ctx __free(tpm2_key_context) = {};
 	int rc;
 
-	ctx.policy = &policy;
 	rc = tpm2_key_decode(payload, private, &ctx);
 	if (rc)
 		return rc;
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.c b/security/keys/trusted-keys/trusted_tpm2_policy.c
index 2e870eab0fc0..68f76466e63b 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.c
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -21,12 +21,25 @@ int tpm2_key_policy_code(void *context, size_t hdrlen, unsigned char tag,
 {
 	struct tpm2_key_context *ctx = context;
 	struct tpm2_policy *policy;
+	u32 code;
+	int ret;
+
+	ret = tpm2_key_der_u32(value, vlen, &code);
+	if (ret)
+		return ret;
 
 	policy = ctx->policy;
-	if (policy->count >= ARRAY_SIZE(policy->cmds))
+	if (!policy) {
+		policy = kzalloc_obj(*policy);
+		if (!policy)
+			return -ENOMEM;
+		ctx->policy = policy;
+	} else if (policy->count >= ARRAY_SIZE(policy->cmds)) {
 		return -E2BIG;
+	}
 
-	return tpm2_key_der_u32(value, vlen, &policy->cmds[policy->count].code);
+	policy->cmds[policy->count].code = code;
+	return 0;
 }
 
 int tpm2_key_policy_params(void *context, size_t hdrlen, unsigned char tag,
@@ -38,7 +51,7 @@ int tpm2_key_policy_params(void *context, size_t hdrlen, unsigned char tag,
 
 	policy = ctx->policy;
 	/* The preceding commandCode action caps the number of entries. */
-	if (vlen > MAX_BLOB_SIZE)
+	if (vlen > TPM_MAX_BLOB_SIZE)
 		return -E2BIG;
 	cmd = &policy->cmds[policy->count];
 	cmd->params = value;
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.h b/security/keys/trusted-keys/trusted_tpm2_policy.h
index b5a4939cb568..0ec034fbd398 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.h
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.h
@@ -7,7 +7,7 @@
 #include <linux/errno.h>
 #include <linux/tpm.h>
 
-#define TPM2_MAX_POLICY_COMMANDS	8
+#define TPM2_MAX_POLICY_COMMANDS	24
 
 struct tpm2_policy_cmd {
 	u32 code;
-- 
2.47.3

