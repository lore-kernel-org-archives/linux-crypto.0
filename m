Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589393;
	b=yR8/dPi3WoiC9fNtCnfpQq70fr4p2mdac8MtSqK5L9YLbMdLy2M8IW1tFo3sZjjR/CPm
	 N6xizbzweJJIo1phY1vyD96GuB6TWjzXhGbWpmvDt78z81NGZUEsgq+1JKCCKr+ob4Osg
	 HI2jftdbD7yzoj2wp2Xl5HtxIqClYQ8Z6mlfL0HtzRuGDFudMOrUfLPya2ltPaN3zCcIk
	 UM4A8x6dSdFuo0mgfvnn/Rf9EVWkvei6dxfVE+EzqetSQTgHn8hK6HZRSDJ9S8yS1JAsx
	 S/yvBRR86YfGAhgnrJlF6bCEaUhm+tVTdzBPhUjizV9kHcnN+tGm5d8E0X9sayfyLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589393;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cq/IbKRJFKVRYQAwkKeA5LKyGyjN7KIirsDZyIsYoPg=;
	b=2C9fWjOGsXxOcc9Nb9wvvOTawoKBBVA5RRW5yZ6uQQmWwSRYIsAAj2Y5Ne/zs6/EFO50
	 Om14tm+5+Hl8094Z+MxO30UhV2VHhzmL3mtTP3TiwTJoHWkQrtcBb/X+jw4BTQpFnJhGS
	 Klk9BGod9r0rKwHZpO1euutU8P8Jej25spjzcdoyW1rPFgNMj0Rn6qIqUllNPtIjJTbpL
	 9FYSVQgWg4vPU8fn6X3J1CfHOf3gTXwqECfdOlx4OtTPtlgd/SpFpgDTaGsMucbfufImP
	 kQJkI/d6QoLN1I7VKLSpHeckcnfiF34uZ96FemxUXMzEgSzWpmWcwvRsN6KJKf7bOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDQdcUjN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E1F606A6B0;
	Fri, 18 Dec 2026 10:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDQdcUjN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF87A1F008B4;
	Fri, 18 Dec 2026 10:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589393;
	bh=cq/IbKRJFKVRYQAwkKeA5LKyGyjN7KIirsDZyIsYoPg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GDQdcUjNRH0umRztM9I7c1PByQkq8lsiMQxa1QIKTo/SxOx7SNuiF5cSDRIj/HOVN
	 s0tswUj/3FTiCJhSfzjEXPpoIIvFdlQGv5ChqVcmJfRCtGEz++OE+hqq+bzdaxTFY/
	 Pg/tTDeaPtZXj6Nlu3wHzYXAv3jItq1T+7vp+o3G/B6spXs+UgyLxeKTeZj48KF2hS
	 qBr3k7ldLCMMoaA0XohPQLTIAxbokeK5uARqrVV7XYdYwTS+Bg99PYvzY0jw6+JY/a
	 LsJE8AKZhlPKUv0YsWapDIP6Yw/1Qv8iYQ8N2UIN+1KME00vROxu6UCGs/ve6cG5n5
	 XMe67FOCDZ9xw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 31/37] KEYS: trusted: Size payloads for larger
 TPMKey policies
From: Sumit Garg <sumit.garg@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>, 
 linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, linux-integrity@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-security-module@vger.kernel.org, 
 Ahmad Fatoum <a.fatoum@pengutronix.de>, Ard Biesheuvel <ardb@kernel.org>, 
 David Gstir <david@sigma-star.at>, David Howells <dhowells@redhat.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
 Eric Biggers <ebiggers@kernel.org>, 
 Eric Snowberg <eric.snowberg@oracle.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Hannes Reinecke <hare@kernel.org>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 James Morris <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>, 
 Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>, 
 Paul Moore <paul@paul-moore.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Peter Huewe <peterhuewe@gmx.de>, Randy Dunlap <rdunlap@infradead.org>, 
 Roberto Sassu <roberto.sassu@huawei.com>, 
 "Serge E. Hallyn" <serge@hallyn.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 sigma star Kernel Team <upstream+dcp@sigma-star.at>, 
 Sumit Garg <sumit.garg@kernel.org>
In-Reply-To: <20261217000802.3450604-32-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-32-jarkko@kernel.org>
Date: Fri, 18 Dec 2026 15:52:57 +0530
Message-Id: <179758937711.13118.545400411522972391.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14807;
 i=sumit.garg@kernel.org; h=from:subject:message-id;
 bh=HdQxSy+4CDbC7mvy6ofcxnlT+chFljtoBMJcuKXN6+g=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVOdvKsz8/3rvPh/P3iTdCVpozH4TxN8Wn3tc5KOmQu
 NhLocqgo5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACaiUMHI8PvLTZcy+f4pUheN
 5iluXLbm0vcHE/3P6012u/crOPZmwUFGhr3rNupYffb7ZPPlYXtks9mraPP6i83bvUy+zfznmhr
 ymR0A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> Eight SHA-512 PCR branches and a PolicyOR list of eight sized digests
> exceed the current limits. Allow 24 commands and TPM blobs up to 2048
> bytes. Allocate policy state only on the first command.
> 
> Size the payload and quota charge to the loaded blob, retaining
> MAX_BLOB_SIZE as the minimum capacity and the limit for other backends.
> Share payload setup and cleanup between creation and update. Reuse the
> original capacity and quota on update.
> 
> Size the TPMKey encoding buffer to the payload instead of a page and check
> the ASN.1 encoder results rather than estimating header sizes.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
>
> diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
> index 13519b2967af..594d3ff7c377 100644
> --- a/include/keys/trusted-type.h
> +++ b/include/keys/trusted-type.h
> @@ -31,11 +31,12 @@ struct trusted_key_payload {
>  	struct rcu_head rcu;
>  	unsigned int key_len;
>  	unsigned int blob_len;
> +	unsigned int blob_size;
>  	unsigned char migratable;
>  	unsigned char old_format;
> -	unsigned char key[MAX_KEY_SIZE + 1];
> -	unsigned char blob[MAX_BLOB_SIZE];
>  	bool has_policy;
> +	unsigned char key[MAX_KEY_SIZE + 1];
> +	unsigned char blob[] __counted_by(blob_size);
>  };
>  
>  struct trusted_key_options {
> @@ -50,6 +51,9 @@ struct trusted_key_ops {
>  	 */
>  	unsigned char migratable;
>  
> +	/* Optional: Maximum size of a loaded blob, MAX_BLOB_SIZE if zero. */
> +	unsigned int max_blob_size;
> +
>  	/* Initialize key interface. */
>  	int (*init)(void);
>  
> diff --git a/include/keys/trusted_tpm.h b/include/keys/trusted_tpm.h
> index e099cec33afb..1ceb7c454197 100644
> --- a/include/keys/trusted_tpm.h
> +++ b/include/keys/trusted_tpm.h
> @@ -5,6 +5,9 @@
>  
>  #include <keys/trusted-type.h>
>  
> +/* Allow for eight SHA-512 PolicyOR branches and their digest list. */
> +#define TPM_MAX_BLOB_SIZE	2048
> +
>  extern struct trusted_key_ops trusted_key_tpm_ops;
>  
>  struct trusted_key_tpm {
> diff --git a/security/keys/trusted-keys/trusted_caam.c b/security/keys/trusted-keys/trusted_caam.c
> index 33000d7bb1cc..071feb200822 100644
> --- a/security/keys/trusted-keys/trusted_caam.c
> +++ b/security/keys/trusted-keys/trusted_caam.c
> @@ -97,7 +97,7 @@ static int trusted_caam_seal(struct trusted_key_payload *p, char *datablob)
>  	int ret;
>  	struct caam_blob_info info = {
>  		.input  = p->key,  .input_len   = p->key_len,
> -		.output = p->blob, .output_len  = MAX_BLOB_SIZE,
> +		.output = p->blob, .output_len  = p->blob_size,
>  		.key_mod = KEYMOD, .key_mod_len = sizeof(KEYMOD) - 1,
>  	};
>  
> diff --git a/security/keys/trusted-keys/trusted_core.c b/security/keys/trusted-keys/trusted_core.c
> index 5603718526db..fe5af1e414d2 100644
> --- a/security/keys/trusted-keys/trusted_core.c
> +++ b/security/keys/trusted-keys/trusted_core.c
> @@ -2,6 +2,7 @@
>  /*
>   * Copyright (C) 2010 IBM Corporation
>   * Copyright (c) 2019-2021, Linaro Limited
> + * Copyright (C) 2026 Opinsys Oy
>   *
>   * See Documentation/security/keys/trusted-encrypted.rst
>   */
> @@ -66,31 +67,36 @@ DEFINE_STATIC_CALL_NULL(trusted_key_get_random,
>  			*trusted_key_sources[0].ops->get_random);
>  static void (*trusted_key_exit)(void);
>  static unsigned char migratable __ro_after_init;
> +static unsigned int max_blob_size __ro_after_init;
>  
>  enum {
> -	Opt_err,
> -	Opt_new, Opt_load, Opt_update,
> +	OPT_ERR,
> +	OPT_NEW,
> +	OPT_LOAD,
> +	OPT_UPDATE,
>  };
>  
>  static const match_table_t key_tokens = {
> -	{Opt_new, "new"},
> -	{Opt_load, "load"},
> -	{Opt_update, "update"},
> -	{Opt_err, NULL}
> +	{ OPT_NEW, "new" },
> +	{ OPT_LOAD, "load" },
> +	{ OPT_UPDATE, "update" },
> +	{ OPT_ERR, NULL },
>  };
>  
>  /*
> - * datablob_parse - parse the keyctl data and fill in the
> - *                  payload structure
> + * datablob_parse - parse the keyctl data and allocate the payload
>   *
> - * On success returns 0, otherwise -EINVAL.
> + * Size the payload for a loaded blob. Return the command on success,
> + * otherwise a negative errno.
>   */
> -static int datablob_parse(char **datablob, struct trusted_key_payload *p)
> +static int datablob_parse(char **datablob, struct key *key,
> +			  const struct trusted_key_payload *old,
> +			  struct trusted_key_payload **payload)
>  {
>  	substring_t args[MAX_OPT_ARGS];
> -	long keylen;
> -	int ret = -EINVAL;
> -	int key_cmd;
> +	unsigned int key_len = 0, blob_len = 0;
> +	unsigned int blob_size;
> +	int key_cmd, ret;
>  	char *c;
>  
>  	/* main command */
> @@ -98,133 +104,109 @@ static int datablob_parse(char **datablob, struct trusted_key_payload *p)
>  	if (!c)
>  		return -EINVAL;
>  	key_cmd = match_token(c, key_tokens, args);
> +	if (old && key_cmd != OPT_UPDATE)
> +		return -EINVAL;
> +
>  	switch (key_cmd) {
> -	case Opt_new:
> +	case OPT_NEW:
>  		/* first argument is key size */
>  		c = strsep(datablob, " \t");
> -		if (!c)
> -			return -EINVAL;
> -		ret = kstrtol(c, 10, &keylen);
> -		if (ret < 0 || keylen < MIN_KEY_SIZE || keylen > MAX_KEY_SIZE)
> +		if (!c || kstrtouint(c, 10, &key_len) ||
> +		    key_len < MIN_KEY_SIZE || key_len > MAX_KEY_SIZE)
>  			return -EINVAL;
> -		p->key_len = keylen;
> -		ret = Opt_new;
>  		break;
> -	case Opt_load:
> +	case OPT_LOAD:
>  		/* first argument is sealed blob */
>  		c = strsep(datablob, " \t");
>  		if (!c)
>  			return -EINVAL;
> -		p->blob_len = strlen(c) / 2;
> -		if (p->blob_len > MAX_BLOB_SIZE)
> +		blob_len = strlen(c) / 2;
> +		if (blob_len > max_blob_size)
>  			return -EINVAL;
> -		ret = hex2bin(p->blob, c, p->blob_len);
> -		if (ret < 0)
> -			return -EINVAL;
> -		ret = Opt_load;
>  		break;
> -	case Opt_update:
> -		ret = Opt_update;
> +	case OPT_UPDATE:
> +		if (!old)
> +			return -EINVAL;
>  		break;
> -	case Opt_err:
> +	default:
>  		return -EINVAL;
>  	}
> -	return ret;
> -}
>  
> -static struct trusted_key_payload *trusted_payload_alloc(struct key *key)
> -{
> -	struct trusted_key_payload *p = NULL;
> -	int ret;
> -
> -	ret = key_payload_reserve(key, sizeof(*p));
> -	if (ret < 0)
> -		goto err;
> -	p = kzalloc_obj(*p);
> +	blob_size = old ? old->blob_size : max(blob_len, MAX_BLOB_SIZE);
> +	if (!old) {
> +		ret = key_payload_reserve(key, struct_size_t(struct trusted_key_payload,
> +							     blob, blob_size));
> +		if (ret)
> +			return ret;
> +	}
> +	struct trusted_key_payload *p __free(kfree_sensitive) =
> +		kzalloc_flex(*p, blob, blob_size);
>  	if (!p)
> -		goto err;
> +		return -ENOMEM;
>  
> -	p->migratable = migratable;
> -err:
> -	return p;
> +	p->blob_size = blob_size;
> +	p->migratable = old ? old->migratable : migratable;
> +	p->key_len = old ? old->key_len : key_len;
> +	p->blob_len = blob_len;
> +	if (old)
> +		memcpy(p->key, old->key, old->key_len);
> +	else if (key_cmd == OPT_LOAD && hex2bin(p->blob, c, blob_len))
> +		return -EINVAL;
> +
> +	*payload = no_free_ptr(p);
> +	return key_cmd;
>  }
>  
> -/*
> - * trusted_instantiate - create a new trusted key
> - *
> - * Unseal an existing trusted blob or, for a new key, get a
> - * random key, then seal and create a trusted key-type key,
> - * adding it to the specified keyring.
> - *
> - * On success, return 0. Otherwise return errno.
> - */
> -static int trusted_instantiate(struct key *key,
> -			       struct key_preparsed_payload *prep)
> +static int trusted_set_payload(struct key *key, struct key_preparsed_payload *prep,
> +			       const struct trusted_key_payload *old)
>  {
> -	struct trusted_key_payload *payload = NULL;
> +	struct trusted_key_payload *payload __free(kfree_sensitive) = NULL;
>  	size_t datalen = prep->datalen;
> -	char *datablob, *orig_datablob;
> -	int ret = 0;
> -	int key_cmd;
> -	size_t key_len;
> +	int key_cmd, ret;
>  
>  	if (datalen == 0 || datalen > 32767 || !prep->data)
>  		return -EINVAL;
>  
> -	orig_datablob = datablob = kmalloc(datalen + 1, GFP_KERNEL);
> -	if (!datablob)
> +	char *data __free(kfree_sensitive) = kmemdup_nul(prep->data, datalen, GFP_KERNEL);
> +	char *datablob = data;
> +
> +	if (!data)
>  		return -ENOMEM;
> -	memcpy(datablob, prep->data, datalen);
> -	datablob[datalen] = '\0';
> +	key_cmd = datablob_parse(&datablob, key, old, &payload);
> +	if (key_cmd < 0)
> +		return key_cmd;
>  
> -	payload = trusted_payload_alloc(key);
> -	if (!payload) {
> -		ret = -ENOMEM;
> -		goto out;
> -	}
> +	dump_payload(payload);
>  
> -	key_cmd = datablob_parse(&datablob, payload);
> -	if (key_cmd < 0) {
> -		ret = key_cmd;
> -		goto out;
> +	if (key_cmd == OPT_NEW) {
> +		ret = static_call(trusted_key_get_random)(payload->key, payload->key_len);
> +		if (ret < 0)
> +			return ret;
> +		if (ret != payload->key_len) {
> +			pr_info("key_create failed (%d)\n", ret);
> +			return -EIO;
> +		}
>  	}
>  
> -	dump_payload(payload);
> -
> -	switch (key_cmd) {
> -	case Opt_load:
> +	if (key_cmd == OPT_LOAD) {
>  		ret = static_call(trusted_key_unseal)(payload, datablob);
>  		dump_payload(payload);
>  		if (ret < 0)
>  			pr_info("key_unseal failed (%d)\n", ret);
> -		break;
> -	case Opt_new:
> -		key_len = payload->key_len;
> -		ret = static_call(trusted_key_get_random)(payload->key,
> -							  key_len);
> -		if (ret < 0)
> -			goto out;
> -
> -		if (ret != key_len) {
> -			pr_info("key_create failed (%d)\n", ret);
> -			ret = -EIO;
> -			goto out;
> -		}
> -
> +	} else {
>  		ret = static_call(trusted_key_seal)(payload, datablob);
>  		if (ret < 0)
>  			pr_info("key_seal failed (%d)\n", ret);
> -		break;
> -	default:
> -		ret = -EINVAL;
>  	}
> -out:
> -	kfree_sensitive(orig_datablob);
> -	if (!ret)
> -		rcu_assign_keypointer(key, payload);
> -	else
> -		kfree_sensitive(payload);
> -	return ret;
> +	if (ret)
> +		return ret;
> +	rcu_assign_keypointer(key, no_free_ptr(payload));
> +	return 0;
> +}
> +
> +static int trusted_instantiate(struct key *key, struct key_preparsed_payload *prep)
> +{
> +	return trusted_set_payload(key, prep, NULL);
>  }
>  
>  static void trusted_rcu_free(struct rcu_head *rcu)
> @@ -241,10 +223,7 @@ static void trusted_rcu_free(struct rcu_head *rcu)
>  static int trusted_update(struct key *key, struct key_preparsed_payload *prep)
>  {
>  	struct trusted_key_payload *p;
> -	struct trusted_key_payload *new_p;
> -	size_t datalen = prep->datalen;
> -	char *datablob, *orig_datablob;
> -	int ret = 0;
> +	int ret;
>  
>  	if (key_is_negative(key))
>  		return -ENOKEY;
> @@ -253,46 +232,11 @@ static int trusted_update(struct key *key, struct key_preparsed_payload *prep)
>  		return -EOPNOTSUPP;
>  	if (!p->migratable)
>  		return -EPERM;
> -	if (datalen == 0 || datalen > 32767 || !prep->data)
> -		return -EINVAL;
> -
> -	orig_datablob = datablob = kmalloc(datalen + 1, GFP_KERNEL);
> -	if (!datablob)
> -		return -ENOMEM;
> -
> -	new_p = trusted_payload_alloc(key);
> -	if (!new_p) {
> -		ret = -ENOMEM;
> -		goto out;
> -	}
> -
> -	memcpy(datablob, prep->data, datalen);
> -	datablob[datalen] = '\0';
> -	ret = datablob_parse(&datablob, new_p);
> -	if (ret != Opt_update) {
> -		ret = -EINVAL;
> -		kfree_sensitive(new_p);
> -		goto out;
> -	}
>  
> -	/* copy old key values, and reseal with new pcrs */
> -	new_p->migratable = p->migratable;
> -	new_p->key_len = p->key_len;
> -	memcpy(new_p->key, p->key, p->key_len);
>  	dump_payload(p);
> -	dump_payload(new_p);
> -
> -	ret = static_call(trusted_key_seal)(new_p, datablob);
> -	if (ret < 0) {
> -		pr_info("key_seal failed (%d)\n", ret);
> -		kfree_sensitive(new_p);
> -		goto out;
> -	}
> -
> -	rcu_assign_keypointer(key, new_p);
> -	call_rcu(&p->rcu, trusted_rcu_free);
> -out:
> -	kfree_sensitive(orig_datablob);
> +	ret = trusted_set_payload(key, prep, p);
> +	if (!ret)
> +		call_rcu(&p->rcu, trusted_rcu_free);
>  	return ret;
>  }
>  
> @@ -379,6 +323,8 @@ static int __init init_trusted(void)
>  		static_call_update(trusted_key_unseal, trusted_key_sources[i].ops->unseal);
>  		static_call_update(trusted_key_get_random, get_random);
>  		migratable = trusted_key_sources[i].ops->migratable;
> +		max_blob_size = trusted_key_sources[i].ops->max_blob_size ?:
> +				MAX_BLOB_SIZE;
>  
>  		ret = trusted_key_sources[i].ops->init();
>  		if (!ret) {
> diff --git a/security/keys/trusted-keys/trusted_dcp.c b/security/keys/trusted-keys/trusted_dcp.c
> index c078adebe190..d4747330fb65 100644
> --- a/security/keys/trusted-keys/trusted_dcp.c
> +++ b/security/keys/trusted-keys/trusted_dcp.c
> @@ -205,7 +205,7 @@ static int trusted_dcp_seal(struct trusted_key_payload *p, char *datablob)
>  	u8 *plain_blob_key;
>  
>  	blen = calc_blob_len(p->key_len);
> -	if (blen > MAX_BLOB_SIZE)
> +	if (blen > p->blob_size)
>  		return -E2BIG;
>  
>  	plain_blob_key = kmalloc(AES_KEYSIZE_128, GFP_KERNEL);
> diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/trusted-keys/trusted_tee.c
> index 87ea549f7f0b..b669adab9f5c 100644
> --- a/security/keys/trusted-keys/trusted_tee.c
> +++ b/security/keys/trusted-keys/trusted_tee.c
> @@ -79,8 +79,7 @@ static int trusted_tee_seal(struct trusted_key_payload *p, char *datablob)
>  	memset(&inv_arg, 0, sizeof(inv_arg));
>  	memset(&param, 0, sizeof(param));
>  
> -	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key,
> -					      sizeof(p->key) + sizeof(p->blob));
> +	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key, sizeof(p->key) + p->blob_size);
>  	if (IS_ERR(reg_shm)) {
>  		dev_err(pvt_data.dev, "shm register failed\n");
>  		ret = PTR_ERR(reg_shm);
> @@ -97,7 +96,7 @@ static int trusted_tee_seal(struct trusted_key_payload *p, char *datablob)
>  	param[0].u.memref.shm_offs = 0;
>  	param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
>  	param[1].u.memref.shm = reg_shm;
> -	param[1].u.memref.size = sizeof(p->blob);
> +	param[1].u.memref.size = p->blob_size;
>  	param[1].u.memref.shm_offs = sizeof(p->key);
>  
>  	ret = tee_client_invoke_func(pvt_data.ctx, &inv_arg, param);
> @@ -134,8 +133,7 @@ static int trusted_tee_unseal(struct trusted_key_payload *p, char *datablob)
>  	memset(&inv_arg, 0, sizeof(inv_arg));
>  	memset(&param, 0, sizeof(param));
>  
> -	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key,
> -					      sizeof(p->key) + sizeof(p->blob));
> +	reg_shm = tee_shm_register_kernel_buf(pvt_data.ctx, p->key, sizeof(p->key) + p->blob_size);

FWIW, for the TEE bits:

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com> # For TEE bits

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
