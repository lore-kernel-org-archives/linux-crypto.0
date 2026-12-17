Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466209;
	b=DJtX10f0N6dlOFW9R3ewO56aRe5+WUArPj13QKWTFPlcCBdJVUk+cVeLwg89M6jkrdZm
	 aWw3eet9EsbaKTNBQDUJQhr2qvl7nU11MOFrJITaF+UFtKbvhMktY7cjWzi4B2iu9Gc3g
	 K2wPdTHt9U3+uw+QcIclyZaGCeF12t1q+/ZJhPV+yeflSXacIy6fgqKKb2vZic3qfiFQk
	 dyGTyqLXNRWUthxCz4AYKNxAsPt1G/h9UM81XyPplA15/kt+CmHrWomPbFpFhLk/VotbD
	 x8N2z2Wljd+6HIYMJ4UDR30PK9ek6Ioy9x/onnqhdnWysgFr+vboEgNmSofcgmS+Wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Sd1HfW50D8T2QOiaGmeB86jq/DiSkalKt2ZjhXasX8c=;
	b=C/5jGxTLBVwloUkxlNEVEk2yHPJ4QXlZ51tc20uTvqM4B+wTxkAxgh5em+SbjileVMJ5
	 bVSXp7WDolGbT1OQWGMi2E17UopA3M8eE3UVhy65WhiFqZMQNHFcCptX7Qh0DIbn8vLEO
	 43j8vmqCTr85hxGZdYHO4g595VbFSm3T/zKb37p5Ehw6J5XyjH2eewiO8AOI4WL4EbCB4
	 QsceqGCNNj0Hm+shF1u3Hx8sxVfM6NAMYQ2Z3b2dqI+kl6/qw0LIOKWCfeWYZkvJZoPSt
	 wRz09BUc7u/7LVD0bnEVjxvWKaVdetGsnP7yJcaISCP0ozdeR2TMJkzu59C6lPcPArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4QV8W+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9125B606A320;
	Thu, 17 Dec 2026 00:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4QV8W+v
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6E9391F01564;
	Thu, 17 Dec 2026 00:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466209;
	bh=Sd1HfW50D8T2QOiaGmeB86jq/DiSkalKt2ZjhXasX8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q4QV8W+vXLGT3KBxQ0qw4SxjtmvEedq3BZGBehuzpsxyK0uBKTXthuGu5vPQCV7NM
	 +vMrQxBNJWNyFT/GCOlBUX8arCOpbR2yAc3Z4W3q6iwUElErFasElSGJYTuN0eIMax
	 lgrBQ3ogileVlzLrVN+MTKEw5hgQcwFU6Ed/QglkAuQwCohAn374frNH2MW/1TCeO0
	 h8ZxMavYSAE8rFpEzxMqpGYEjiGZJxpXpwxySLdTFABiV1Q6c+ECMjEInV3AdKIbBa
	 KI2MYEtq4VLEMYOvJ13sxpScf2py9nRFr1kwPjFswM0Ss/cZ7IJc/6c+xGh39mmPWu
	 WYQD2eNGpmOVA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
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
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 31/37] KEYS: trusted: Size payloads for larger TPMKey policies
Date: Thu, 17 Dec 2026 02:07:56 +0200
Message-ID: <20261217000802.3450604-32-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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

Eight SHA-512 PCR branches and a PolicyOR list of eight sized digests
exceed the current limits. Allow 24 commands and TPM blobs up to 2048
bytes. Allocate policy state only on the first command.

Size the payload and quota charge to the loaded blob, retaining
MAX_BLOB_SIZE as the minimum capacity and the limit for other backends.
Share payload setup and cleanup between creation and update. Reuse the
original capacity and quota on update.

Size the TPMKey encoding buffer to the payload instead of a page and check
the ASN.1 encoder results rather than estimating header sizes.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 include/keys/trusted-type.h                   |   8 +-
 include/keys/trusted_tpm.h                    |   3 +
 security/keys/trusted-keys/trusted_caam.c     |   2 +-
 security/keys/trusted-keys/trusted_core.c     | 234 +++++++-----------
 security/keys/trusted-keys/trusted_dcp.c      |   2 +-
 security/keys/trusted-keys/trusted_tee.c      |   8 +-
 security/keys/trusted-keys/trusted_tpm1.c     |   1 +
 security/keys/trusted-keys/trusted_tpm2.c     |  70 ++----
 .../keys/trusted-keys/trusted_tpm2_policy.c   |  19 +-
 .../keys/trusted-keys/trusted_tpm2_policy.h   |   2 +-
 10 files changed, 149 insertions(+), 200 deletions(-)

diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
index 13519b2967af..594d3ff7c377 100644
--- a/include/keys/trusted-type.h
+++ b/include/keys/trusted-type.h
@@ -31,11 +31,12 @@ struct trusted_key_payload {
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
@@ -50,6 +51,9 @@ struct trusted_key_ops {
 	 */
 	unsigned char migratable;
 
+	/* Optional: Maximum size of a loaded blob, MAX_BLOB_SIZE if zero. */
+	unsigned int max_blob_size;
+
 	/* Initialize key interface. */
 	int (*init)(void);
 
diff --git a/include/keys/trusted_tpm.h b/include/keys/trusted_tpm.h
index e099cec33afb..1ceb7c454197 100644
--- a/include/keys/trusted_tpm.h
+++ b/include/keys/trusted_tpm.h
@@ -5,6 +5,9 @@
 
 #include <keys/trusted-type.h>
 
+/* Allow for eight SHA-512 PolicyOR branches and their digest list. */
+#define TPM_MAX_BLOB_SIZE	2048
+
 extern struct trusted_key_ops trusted_key_tpm_ops;
 
 struct trusted_key_tpm {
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
index 5603718526db..fe5af1e414d2 100644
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
@@ -66,31 +67,36 @@ DEFINE_STATIC_CALL_NULL(trusted_key_get_random,
 			*trusted_key_sources[0].ops->get_random);
 static void (*trusted_key_exit)(void);
 static unsigned char migratable __ro_after_init;
+static unsigned int max_blob_size __ro_after_init;
 
 enum {
-	Opt_err,
-	Opt_new, Opt_load, Opt_update,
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
 
 /*
- * datablob_parse - parse the keyctl data and fill in the
- *                  payload structure
+ * datablob_parse - parse the keyctl data and allocate the payload
  *
- * On success returns 0, otherwise -EINVAL.
+ * Size the payload for a loaded blob. Return the command on success,
+ * otherwise a negative errno.
  */
-static int datablob_parse(char **datablob, struct trusted_key_payload *p)
+static int datablob_parse(char **datablob, struct key *key,
+			  const struct trusted_key_payload *old,
+			  struct trusted_key_payload **payload)
 {
 	substring_t args[MAX_OPT_ARGS];
-	long keylen;
-	int ret = -EINVAL;
-	int key_cmd;
+	unsigned int key_len = 0, blob_len = 0;
+	unsigned int blob_size;
+	int key_cmd, ret;
 	char *c;
 
 	/* main command */
@@ -98,133 +104,109 @@ static int datablob_parse(char **datablob, struct trusted_key_payload *p)
 	if (!c)
 		return -EINVAL;
 	key_cmd = match_token(c, key_tokens, args);
+	if (old && key_cmd != OPT_UPDATE)
+		return -EINVAL;
+
 	switch (key_cmd) {
-	case Opt_new:
+	case OPT_NEW:
 		/* first argument is key size */
 		c = strsep(datablob, " \t");
-		if (!c)
-			return -EINVAL;
-		ret = kstrtol(c, 10, &keylen);
-		if (ret < 0 || keylen < MIN_KEY_SIZE || keylen > MAX_KEY_SIZE)
+		if (!c || kstrtouint(c, 10, &key_len) ||
+		    key_len < MIN_KEY_SIZE || key_len > MAX_KEY_SIZE)
 			return -EINVAL;
-		p->key_len = keylen;
-		ret = Opt_new;
 		break;
-	case Opt_load:
+	case OPT_LOAD:
 		/* first argument is sealed blob */
 		c = strsep(datablob, " \t");
 		if (!c)
 			return -EINVAL;
-		p->blob_len = strlen(c) / 2;
-		if (p->blob_len > MAX_BLOB_SIZE)
+		blob_len = strlen(c) / 2;
+		if (blob_len > max_blob_size)
 			return -EINVAL;
-		ret = hex2bin(p->blob, c, p->blob_len);
-		if (ret < 0)
-			return -EINVAL;
-		ret = Opt_load;
 		break;
-	case Opt_update:
-		ret = Opt_update;
+	case OPT_UPDATE:
+		if (!old)
+			return -EINVAL;
 		break;
-	case Opt_err:
+	default:
 		return -EINVAL;
 	}
-	return ret;
-}
 
-static struct trusted_key_payload *trusted_payload_alloc(struct key *key)
-{
-	struct trusted_key_payload *p = NULL;
-	int ret;
-
-	ret = key_payload_reserve(key, sizeof(*p));
-	if (ret < 0)
-		goto err;
-	p = kzalloc_obj(*p);
+	blob_size = old ? old->blob_size : max(blob_len, MAX_BLOB_SIZE);
+	if (!old) {
+		ret = key_payload_reserve(key, struct_size_t(struct trusted_key_payload,
+							     blob, blob_size));
+		if (ret)
+			return ret;
+	}
+	struct trusted_key_payload *p __free(kfree_sensitive) =
+		kzalloc_flex(*p, blob, blob_size);
 	if (!p)
-		goto err;
+		return -ENOMEM;
 
-	p->migratable = migratable;
-err:
-	return p;
+	p->blob_size = blob_size;
+	p->migratable = old ? old->migratable : migratable;
+	p->key_len = old ? old->key_len : key_len;
+	p->blob_len = blob_len;
+	if (old)
+		memcpy(p->key, old->key, old->key_len);
+	else if (key_cmd == OPT_LOAD && hex2bin(p->blob, c, blob_len))
+		return -EINVAL;
+
+	*payload = no_free_ptr(p);
+	return key_cmd;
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
+	struct trusted_key_payload *payload __free(kfree_sensitive) = NULL;
 	size_t datalen = prep->datalen;
-	char *datablob, *orig_datablob;
-	int ret = 0;
-	int key_cmd;
-	size_t key_len;
+	int key_cmd, ret;
 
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
+	key_cmd = datablob_parse(&datablob, key, old, &payload);
+	if (key_cmd < 0)
+		return key_cmd;
 
-	payload = trusted_payload_alloc(key);
-	if (!payload) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	dump_payload(payload);
 
-	key_cmd = datablob_parse(&datablob, payload);
-	if (key_cmd < 0) {
-		ret = key_cmd;
-		goto out;
+	if (key_cmd == OPT_NEW) {
+		ret = static_call(trusted_key_get_random)(payload->key, payload->key_len);
+		if (ret < 0)
+			return ret;
+		if (ret != payload->key_len) {
+			pr_info("key_create failed (%d)\n", ret);
+			return -EIO;
+		}
 	}
 
-	dump_payload(payload);
-
-	switch (key_cmd) {
-	case Opt_load:
+	if (key_cmd == OPT_LOAD) {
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
@@ -241,10 +223,7 @@ static void trusted_rcu_free(struct rcu_head *rcu)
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
@@ -253,46 +232,11 @@ static int trusted_update(struct key *key, struct key_preparsed_payload *prep)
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
-
-	memcpy(datablob, prep->data, datalen);
-	datablob[datalen] = '\0';
-	ret = datablob_parse(&datablob, new_p);
-	if (ret != Opt_update) {
-		ret = -EINVAL;
-		kfree_sensitive(new_p);
-		goto out;
-	}
 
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
 
@@ -379,6 +323,8 @@ static int __init init_trusted(void)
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
index a8dbe2cc77fd..338b9171ea8e 100644
--- a/security/keys/trusted-keys/trusted_tpm1.c
+++ b/security/keys/trusted-keys/trusted_tpm1.c
@@ -987,6 +987,7 @@ static void trusted_tpm_exit(void)
 
 struct trusted_key_ops trusted_key_tpm_ops = {
 	.migratable = 1, /* migratable by default */
+	.max_blob_size = TPM_MAX_BLOB_SIZE,
 	.init = trusted_tpm_init,
 	.seal = trusted_tpm_seal,
 	.unseal = trusted_tpm_unseal,
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 9924184b8cd7..ee96f74ba57b 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -47,25 +47,21 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 			   const u8 *src, u32 len)
 {
 	struct trusted_key_tpm *private = options->private;
-	const int SCRATCH_SIZE = PAGE_SIZE;
 	u8 *scratch __free(kfree) = NULL;
 	struct tpm2_key_context ctx;
-	u8 *work, *work1;
-	u8 *end_work;
+	u8 *work, *end_work;
 	int ret;
 
 	ret = tpm2_key_parse_blob(&ctx, src, len);
 	if (ret)
 		return ret == -E2BIG ? -EIO : ret;
 
-	scratch = kmalloc(SCRATCH_SIZE, GFP_KERNEL);
+	scratch = kmalloc(payload->blob_size, GFP_KERNEL);
 	if (!scratch)
 		return -ENOMEM;
 
-	work = scratch;
-	end_work = scratch + SCRATCH_SIZE;
-
-	work = asn1_encode_oid(work, end_work, tpm2key_oid,
+	end_work = scratch + payload->blob_size;
+	work = asn1_encode_oid(scratch, end_work, tpm2key_oid,
 			       asn1_oid_len(tpm2key_oid));
 
 	if (private->blobauth_len == 0) {
@@ -78,31 +74,18 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 		work = asn1_encode_tag(work, end_work, 0, bool, w - bool);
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
-
 	work = asn1_encode_integer(work, end_work, private->keyhandle);
 	work = asn1_encode_octet_string(work, end_work, ctx.pub, ctx.pub_len);
 	work = asn1_encode_octet_string(work, end_work, ctx.priv, ctx.priv_len);
+	if (IS_ERR(work))
+		return PTR_ERR(work);
 
-	work1 = payload->blob;
-	work1 = asn1_encode_sequence(work1, work1 + sizeof(payload->blob),
-				     scratch, work - scratch);
-	if (IS_ERR(work1)) {
-		ret = PTR_ERR(work1);
-		pr_err("BUG: ASN.1 encoder failed with %d\n", ret);
-		return ret;
-	}
+	work = asn1_encode_sequence(payload->blob, payload->blob + payload->blob_size,
+				    scratch, work - scratch);
+	if (IS_ERR(work))
+		return PTR_ERR(work);
 
-	return work1 - payload->blob;
+	return work - payload->blob;
 }
 
 static int tpm2_key_decode(struct trusted_key_payload *payload,
@@ -142,7 +125,7 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	attrs = get_unaligned_be32(ctx->pub + 3 * sizeof(u16));
 	payload->migratable = (attrs & fixed) != fixed;
 
-	if (ctx->policy->count) {
+	if (ctx->policy) {
 		if (private->policyhandle)
 			return -EINVAL;
 		return tpm2_policy_verify(ctx);
@@ -419,7 +402,8 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 		goto out;
 	}
 
-	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && !ctx->policy->auth_value)
+	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) &&
+	    (!ctx->policy || !ctx->policy->auth_value))
 		goto out;
 
 	name_alg = get_unaligned_be16(ctx->pub + 2 * sizeof(u16));
@@ -461,6 +445,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 {
 	unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
 	const struct tpm2_policy *policy = ctx->policy;
+	bool auth_value = policy && policy->auth_value;
 	u32 policy_handle = private->policyhandle;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	off_t offset = TPM_HEADER_SIZE;
@@ -469,9 +454,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	u8 *data;
 	int rc;
 
-	if (policy->count) {
-		rc = tpm2_start_policy_session(chip, policy->auth_value,
-					       policy->hash_alg, &policy_handle);
+	if (policy) {
+		rc = tpm2_start_policy_session(chip, auth_value, policy->hash_alg, &policy_handle);
 		if (rc)
 			return rc;
 		rc = tpm2_policy_run(chip, policy, policy_handle);
@@ -479,7 +463,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			goto out_session;
 	}
 
-	if (!policy->auth_value) {
+	if (!auth_value) {
 		rc = tpm2_start_auth_session(chip);
 		if (rc)
 			goto out_session;
@@ -490,19 +474,19 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	if (rc)
 		goto out_session;
 
-	if (policy->auth_value || !policy_handle) {
+	if (auth_value || !policy_handle) {
 		u8 attrs = IS_ENABLED(CONFIG_TCG_TPM2_HMAC) ? TPM2_SA_ENCRYPT : 0;
 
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
 
@@ -534,16 +518,18 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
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
@@ -557,12 +543,10 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
 			struct trusted_key_options *options)
 {
+	struct tpm2_key_context ctx __free(tpm2_key_context) = {};
 	struct trusted_key_tpm *private = options->private;
-	struct tpm2_key_context ctx = {};
-	struct tpm2_policy policy = {};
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

