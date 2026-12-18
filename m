Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.93.131.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595051;
	b=mdJQ+xDBmNrPPg4W6HaIDDdhdRJyWeBNAj/OJ4HfhNH4dK5ni7Ea9en/O032f0f2caqW
	 eW4VKmfOJrZwrT0/WQ4ZgwhJixhIKkhTEHA/2ucRCCIFjU3f//oX5F3SwSq/op+Kr6Fob
	 Y1mdiYvoK55ICJL994UrNXuAPoxQvS2FK8MOPOirNvthcGsnRiYfECorjioMpfljNoWvP
	 CfCJGhK+itZXT001+fW64ViHGxBuzAmNV3lTy9/tX+HMIk6KgOY4LRDx5lbG2ez2328fC
	 vaLbZ7eF7p/luLpzMpqRBe8/ss7X1B69XzySOh6XaO1x0pAy2wFTlvaMZWPHMj00UMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595051;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ZNoerZ7EIl4FL0gqnTV/ykbtb6n6fucFRm9RKDaaOBs=;
	b=FEfi0h9E2hYk6CK7HmHsaQBiRvmjWQ5wYb+qF2BK3xZxtDJzxKRCia6kk9fJI3qn6aif
	 J3S9AUJgqRVX7PuYDeLi4c1c4Gc6XW3qOVYv5ugZXecBg4eDbelT4HnWapT3ftH4qXwJw
	 sarn9GCH1foqVX7Ovs7KB+uS3/3MNp+Z2znXNaL6gq6FAc6SJRipA+lRjmleHot/wmL36
	 I0+DsibJ1Q0l8nJq2KS38vRV2qqUFBznIvfk5j6jJbV0Za9RdQQkUitk6rjTpWn4wl1M1
	 05CaZ7wJgjsAZSPCyiIVldUDhqha4rXHQTEb14cQas9G/twxht76UOj3Nof/Yil6jAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=earth.li;
	spf=pass smtp.mailfrom=earth.li;
	dkim=pass header.d=earth.li header.i=@earth.li header.a=rsa-sha256 header.s=the header.b=QQzglBAX;
	arc=none smtp.remote-ip=93.93.131.124
Received: from the.earth.li (the.earth.li [93.93.131.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C996606A32D;
	Fri, 18 Dec 2026 11:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C996606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=earth.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=earth.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=earth.li header.i=@earth.li header.a=rsa-sha256 header.s=the header.b=QQzglBAX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=earth.li;
	s=the; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:
	Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=ZNoerZ7EIl4FL0gqnTV/ykbtb6n6fucFRm9RKDaaOBs=; b=QQzglBAXY1faj8rgGMJcXKXEQj
	QP8NO6YODpm7sNCZBnCJBNDF/pv4E3ZYbxDqHVFyVE6VXSJl8SeseztH2dc9FwW0Um/rm6rGfzXzj
	RgUvTZilc0f2+6fbv+cdfLcwhpU7FcV1v6b2W46HrSf8i2cc46BJNwcXXV1OUHcoMwZYiAxNXp3He
	qUz+QkWGIyImS0BTpY3310UWEbAs9pzdxcK31h145W9sAi0N+DRls4IgcXxj0TRx2yR8GQk6ZFr/W
	KNFEGZraDMiL3uBkGkkGBSApai2ORd1YFlMmddjKimLOOTDhHlBxZFZLRfq1xuacZkbAgNUT6nnNi
	UqODC1Rg==;
Received: from noodles by the.earth.li with local (Exim 4.98.2)
	(envelope-from <noodles@earth.li>)
	id 1xeWaU-0000000CQ5Q-3YxF;
	Fri, 18 Dec 2026 11:57:26 +0000
Date: Fri, 18 Dec 2026 11:57:26 +0000
From: Jonathan McDowell <noodles@earth.li>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH v5 17/38] tcg: Move algorithm identifiers to linux/tcg.h
Message-ID: <ayUfpiqQm16wyVbC@earth.li>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-18-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217235106.2732079-18-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:50:45AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> The TCG Algorithm Registry assigns identifiers used by both TPM commands
> and measured boot. Users of these identifiers should not have to include
> the TPM command definitions.
> 
> Move the assigned values to a standalone header and use the TCG_ALG_
> prefix from Table 2 of the registry. Keep the TPM-specific error value
> and PCR bank limit in <linux/tpm_command.h>.
> 
> Link: https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
> Link: https://lore.kernel.org/r/20261211203945.GL2497031@ziepe.ca
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Reviewed-by: Jonathan McDowell <noodles@meta.com>

> ---
>  MAINTAINERS                               |  1 +
>  drivers/char/tpm/tpm-sysfs.c              | 24 ++++++++---------
>  drivers/char/tpm/tpm1-cmd.c               |  2 +-
>  drivers/char/tpm/tpm2-cmd.c               | 18 ++++++-------
>  drivers/char/tpm/tpm2-sessions.c          | 32 +++++++++++------------
>  include/linux/tcg.h                       | 21 +++++++++++++++
>  include/linux/tpm_command.h               | 22 +++-------------
>  security/integrity/ima/ima_crypto.c       |  4 +--
>  security/keys/trusted-keys/trusted_tpm2.c |  4 +--
>  9 files changed, 67 insertions(+), 61 deletions(-)
>  create mode 100644 include/linux/tcg.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 8eaabe2747c5..acd228dcfb60 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28941,6 +28941,7 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
>  F:	Documentation/devicetree/bindings/tpm/
>  F:	drivers/char/tpm/
> +F:	include/linux/tcg.h
>  F:	include/linux/tpm*.h
>  F:	include/uapi/linux/vtpm_proxy.h
>  F:	tools/testing/selftests/tpm2/
> diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
> index 533b0ae63541..4917b3390869 100644
> --- a/drivers/char/tpm/tpm-sysfs.c
> +++ b/drivers/char/tpm/tpm-sysfs.c
> @@ -476,11 +476,11 @@ static ssize_t pcr_value_show(struct device *dev,
>   * pcr-<hash>, so it must not clash with any other names already
>   * in the sysfs directory.
>   */
> -PCR_ATTR_BUILD(TPM_ALG_SHA1, sha1);
> -PCR_ATTR_BUILD(TPM_ALG_SHA256, sha256);
> -PCR_ATTR_BUILD(TPM_ALG_SHA384, sha384);
> -PCR_ATTR_BUILD(TPM_ALG_SHA512, sha512);
> -PCR_ATTR_BUILD(TPM_ALG_SM3_256, sm3);
> +PCR_ATTR_BUILD(TCG_ALG_SHA1, sha1);
> +PCR_ATTR_BUILD(TCG_ALG_SHA256, sha256);
> +PCR_ATTR_BUILD(TCG_ALG_SHA384, sha384);
> +PCR_ATTR_BUILD(TCG_ALG_SHA512, sha512);
> +PCR_ATTR_BUILD(TCG_ALG_SM3_256, sm3);
>  
>  
>  void tpm_sysfs_add_device(struct tpm_chip *chip)
> @@ -500,19 +500,19 @@ void tpm_sysfs_add_device(struct tpm_chip *chip)
>  	/* add one group for each bank hash */
>  	for (i = 0; i < chip->nr_allocated_banks; i++) {
>  		switch (chip->allocated_banks[i].alg_id) {
> -		case TPM_ALG_SHA1:
> +		case TCG_ALG_SHA1:
>  			chip->groups[chip->groups_cnt++] = &pcr_group_sha1;
>  			break;
> -		case TPM_ALG_SHA256:
> +		case TCG_ALG_SHA256:
>  			chip->groups[chip->groups_cnt++] = &pcr_group_sha256;
>  			break;
> -		case TPM_ALG_SHA384:
> +		case TCG_ALG_SHA384:
>  			chip->groups[chip->groups_cnt++] = &pcr_group_sha384;
>  			break;
> -		case TPM_ALG_SHA512:
> +		case TCG_ALG_SHA512:
>  			chip->groups[chip->groups_cnt++] = &pcr_group_sha512;
>  			break;
> -		case TPM_ALG_SM3_256:
> +		case TCG_ALG_SM3_256:
>  			chip->groups[chip->groups_cnt++] = &pcr_group_sm3;
>  			break;
>  		default:
> @@ -530,9 +530,7 @@ void tpm_sysfs_add_device(struct tpm_chip *chip)
>  	}
>  
>  	/*
> -	 * This will only trigger if someone has added an additional
> -	 * hash to the tpm_algorithms enum without incrementing
> -	 * TPM_MAX_HASHES.
> +	 * Adding a new PCR hash algorithm here requires updating TPM_MAX_HASHES.
>  	 */
>  	WARN_ON(chip->groups_cnt > TPM_MAX_HASHES + 1);
>  }
> diff --git a/drivers/char/tpm/tpm1-cmd.c b/drivers/char/tpm/tpm1-cmd.c
> index 1f4e42db0cfa..7633c13e4933 100644
> --- a/drivers/char/tpm/tpm1-cmd.c
> +++ b/drivers/char/tpm/tpm1-cmd.c
> @@ -740,7 +740,7 @@ int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr)
>   */
>  int tpm1_get_pcr_allocation(struct tpm_chip *chip)
>  {
> -	chip->allocated_banks[0].alg_id = TPM_ALG_SHA1;
> +	chip->allocated_banks[0].alg_id = TCG_ALG_SHA1;
>  	chip->allocated_banks[0].digest_size = hash_digest_size[HASH_ALGO_SHA1];
>  	chip->allocated_banks[0].crypto_id = HASH_ALGO_SHA1;
>  	chip->nr_allocated_banks = 1;
> diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
> index 0a5830b26177..f044a8115559 100644
> --- a/drivers/char/tpm/tpm2-cmd.c
> +++ b/drivers/char/tpm/tpm2-cmd.c
> @@ -25,11 +25,11 @@ module_param(disable_pcr_integrity, bool, 0444);
>  MODULE_PARM_DESC(disable_pcr_integrity, "Disable integrity protection of TPM2_PCR_Extend");
>  
>  static const struct tpm2_hash tpm2_hash_map[] = {
> -	{HASH_ALGO_SHA1, TPM_ALG_SHA1},
> -	{HASH_ALGO_SHA256, TPM_ALG_SHA256},
> -	{HASH_ALGO_SHA384, TPM_ALG_SHA384},
> -	{HASH_ALGO_SHA512, TPM_ALG_SHA512},
> -	{HASH_ALGO_SM3_256, TPM_ALG_SM3_256},
> +	{HASH_ALGO_SHA1, TCG_ALG_SHA1},
> +	{HASH_ALGO_SHA256, TCG_ALG_SHA256},
> +	{HASH_ALGO_SHA384, TCG_ALG_SHA384},
> +	{HASH_ALGO_SHA512, TCG_ALG_SHA512},
> +	{HASH_ALGO_SM3_256, TCG_ALG_SM3_256},
>  };
>  
>  int tpm2_find_hash_alg(unsigned int crypto_id)
> @@ -679,13 +679,13 @@ static int name_size(const u8 *name)
>  	u16 hash_alg = get_unaligned_be16(name);
>  
>  	switch (hash_alg) {
> -	case TPM_ALG_SHA1:
> +	case TCG_ALG_SHA1:
>  		return SHA1_DIGEST_SIZE + 2;
> -	case TPM_ALG_SHA256:
> +	case TCG_ALG_SHA256:
>  		return SHA256_DIGEST_SIZE + 2;
> -	case TPM_ALG_SHA384:
> +	case TCG_ALG_SHA384:
>  		return SHA384_DIGEST_SIZE + 2;
> -	case TPM_ALG_SHA512:
> +	case TCG_ALG_SHA512:
>  		return SHA512_DIGEST_SIZE + 2;
>  	default:
>  		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
> index dd2d2c89612f..06cc6d1bba25 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c
> @@ -878,13 +878,13 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
>  
>  	/* symmetric encryption parameters */
>  	/* symmetric algorithm */
> -	tpm_buf_append_u16(buf, TPM_ALG_AES);
> +	tpm_buf_append_u16(buf, TCG_ALG_AES);
>  	/* bits for symmetric algorithm */
>  	tpm_buf_append_u16(buf, AES_KEY_BITS);
>  	/* symmetric algorithm mode (must be CFB) */
> -	tpm_buf_append_u16(buf, TPM_ALG_CFB);
> +	tpm_buf_append_u16(buf, TCG_ALG_CFB);
>  	/* hash algorithm for session */
> -	tpm_buf_append_u16(buf, TPM_ALG_SHA256);
> +	tpm_buf_append_u16(buf, TCG_ALG_SHA256);
>  
>  	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
>  	if (!rc)
> @@ -967,7 +967,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
>  	/*
>  	 * Now we have the public area, compute the name of the object.
>  	 */
> -	put_unaligned_be16(TPM_ALG_SHA256, resp_name);
> +	put_unaligned_be16(TCG_ALG_SHA256, resp_name);
>  	sha256(&buf->data[offset_t], len, resp_name + 2);
>  
>  	/* validate the public key */
> @@ -975,14 +975,14 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
>  		goto err;
>  
>  	/* key type (must be what we asked for) */
> -	if (val != TPM_ALG_ECC)
> +	if (val != TCG_ALG_ECC)
>  		goto err_inval;
>  
>  	if (!tpm_buf_read_u16(buf, &offset_t, &val))
>  		goto err;
>  
>  	/* name algorithm */
> -	if (val != TPM_ALG_SHA256)
> +	if (val != TCG_ALG_SHA256)
>  		goto err_inval;
>  
>  	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
> @@ -1001,7 +1001,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
>  	/* symmetric key parameters */
>  	if (!tpm_buf_read_u16(buf, &offset_t, &val))
>  		goto err;
> -	if (val != TPM_ALG_AES)
> +	if (val != TCG_ALG_AES)
>  		goto err_inval;
>  
>  	/* symmetric key length */
> @@ -1013,13 +1013,13 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
>  	/* symmetric encryption scheme */
>  	if (!tpm_buf_read_u16(buf, &offset_t, &val))
>  		goto err;
> -	if (val != TPM_ALG_CFB)
> +	if (val != TCG_ALG_CFB)
>  		goto err_inval;
>  
>  	/* signing scheme */
>  	if (!tpm_buf_read_u16(buf, &offset_t, &val))
>  		goto err;
> -	if (val != TPM_ALG_NULL)
> +	if (val != TCG_ALG_NULL)
>  		goto err_inval;
>  
>  	/* ECC Curve */
> @@ -1031,7 +1031,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
>  	/* KDF Scheme */
>  	if (!tpm_buf_read_u16(buf, &offset_t, &val))
>  		goto err;
> -	if (val != TPM_ALG_NULL)
> +	if (val != TCG_ALG_NULL)
>  		goto err_inval;
>  
>  	/* extract public key (x and y points) */
> @@ -1172,10 +1172,10 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
>  	 */
>  
>  	/* key type */
> -	tpm_buf_append_u16(template, TPM_ALG_ECC);
> +	tpm_buf_append_u16(template, TCG_ALG_ECC);
>  
>  	/* name algorithm */
> -	tpm_buf_append_u16(template, TPM_ALG_SHA256);
> +	tpm_buf_append_u16(template, TCG_ALG_SHA256);
>  
>  	/* object properties */
>  	tpm_buf_append_u32(template, TPM2_OA_NULL_KEY);
> @@ -1186,22 +1186,22 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
>  	/* BEGIN parameters: key specific; for ECC*/
>  
>  	/* symmetric algorithm */
> -	tpm_buf_append_u16(template, TPM_ALG_AES);
> +	tpm_buf_append_u16(template, TCG_ALG_AES);
>  
>  	/* bits for symmetric algorithm */
>  	tpm_buf_append_u16(template, AES_KEY_BITS);
>  
>  	/* algorithm mode (must be CFB) */
> -	tpm_buf_append_u16(template, TPM_ALG_CFB);
> +	tpm_buf_append_u16(template, TCG_ALG_CFB);
>  
>  	/* scheme (NULL means any scheme) */
> -	tpm_buf_append_u16(template, TPM_ALG_NULL);
> +	tpm_buf_append_u16(template, TCG_ALG_NULL);
>  
>  	/* ECC Curve ID */
>  	tpm_buf_append_u16(template, TPM2_ECC_NIST_P256);
>  
>  	/* KDF Scheme */
> -	tpm_buf_append_u16(template, TPM_ALG_NULL);
> +	tpm_buf_append_u16(template, TCG_ALG_NULL);
>  
>  	/* unique: key specific; for ECC it is two zero size points */
>  	tpm_buf_append_u16(template, 0);
> diff --git a/include/linux/tcg.h b/include/linux/tcg.h
> new file mode 100644
> index 000000000000..e85ec46d9aa3
> --- /dev/null
> +++ b/include/linux/tcg.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/* Copyright (C) 2026 Opinsys Oy */
> +
> +#ifndef _LINUX_TCG_H
> +#define _LINUX_TCG_H
> +
> +/* TCG Algorithm Registry, version 2.0, Table 2: TCG_ALG_ID */

Nit: Is it perhaps worth expanding TCG to "Trusted Computing Group 
(TCG)" here, to help those who aren't as familiar with it?

> +enum tcg_algorithm {
> +	TCG_ALG_SHA1		= 0x0004,
> +	TCG_ALG_AES		= 0x0006,
> +	TCG_ALG_KEYEDHASH	= 0x0008,
> +	TCG_ALG_SHA256		= 0x000B,
> +	TCG_ALG_SHA384		= 0x000C,
> +	TCG_ALG_SHA512		= 0x000D,
> +	TCG_ALG_NULL		= 0x0010,
> +	TCG_ALG_SM3_256		= 0x0012,
> +	TCG_ALG_ECC		= 0x0023,
> +	TCG_ALG_CFB		= 0x0043,
> +};
> +
> +#endif /* _LINUX_TCG_H */
> diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
> index ccdea1ef43bc..ba6fc24d16df 100644
> --- a/include/linux/tpm_command.h
> +++ b/include/linux/tpm_command.h
> @@ -1,8 +1,10 @@
>  /* SPDX-License-Identifier: GPL-2.0 */
> +
>  #ifndef __LINUX_TPM_COMMAND_H__
>  #define __LINUX_TPM_COMMAND_H__
>  
>  #include <crypto/sha2.h>
> +#include <linux/tcg.h>
>  
>  /*
>   * == TPM 1 Family Chips ==
> @@ -454,20 +456,7 @@ struct tpm2_context {
>   */
>  #define TPM2_MAX_PCR_BANKS	8
>  
> -/* If you add a new hash to this, increment TPM_MAX_HASHES below */
> -enum tpm_algorithms {
> -	TPM_ALG_ERROR		= 0x0000,
> -	TPM_ALG_SHA1		= 0x0004,
> -	TPM_ALG_AES		= 0x0006,
> -	TPM_ALG_KEYEDHASH	= 0x0008,
> -	TPM_ALG_SHA256		= 0x000B,
> -	TPM_ALG_SHA384		= 0x000C,
> -	TPM_ALG_SHA512		= 0x000D,
> -	TPM_ALG_NULL		= 0x0010,
> -	TPM_ALG_SM3_256		= 0x0012,
> -	TPM_ALG_ECC		= 0x0023,
> -	TPM_ALG_CFB		= 0x0043,
> -};
> +#define TPM_ALG_ERROR		0x0000
>  
>  /*
>   * The locality (0 - 4) for a TPM, as defined in section 3.2 of the
> @@ -492,10 +481,7 @@ struct tpm_bank_info {
>  	u16 crypto_id;
>  };
>  
> -/*
> - * Maximum number of hashing algorithms a TPM can have.  This is
> - * basically a count of every hash in tpm_algorithms above
> - */
> +/* Number of hash algorithms supported by the TPM PCR bank code. */
>  #define TPM_MAX_HASHES		5
>  
>  struct tpm_digest {
> diff --git a/security/integrity/ima/ima_crypto.c b/security/integrity/ima/ima_crypto.c
> index 0d72b48249ee..bd8d40a9d711 100644
> --- a/security/integrity/ima/ima_crypto.c
> +++ b/security/integrity/ima/ima_crypto.c
> @@ -342,7 +342,7 @@ int ima_calc_field_array_hash(struct ima_field_data *field_data,
>  	if (rc)
>  		return rc;
>  
> -	entry->digests[ima_sha1_idx].alg_id = TPM_ALG_SHA1;
> +	entry->digests[ima_sha1_idx].alg_id = TCG_ALG_SHA1;
>  
>  	for (i = 0; i < NR_BANKS(ima_tpm_chip) + ima_extra_slots; i++) {
>  		if (i == ima_sha1_idx)
> @@ -466,7 +466,7 @@ static int ima_calc_boot_aggregate_tfm(char *digest, u16 alg_id,
>  	 * in a typical PCR allocation. Registers 8-9 are only included in
>  	 * non-SHA1 boot_aggregate digests to avoid ambiguity.
>  	 */
> -	if (alg_id != TPM_ALG_SHA1) {
> +	if (alg_id != TCG_ALG_SHA1) {
>  		for (i = TPM_PCR8; i < TPM_PCR10; i++) {
>  			ima_pcrread(i, &d);
>  			rc = crypto_shash_update(shash, d.digest,
> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
> index 3d7a23a7584e..7974b99f9cf2 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c
> @@ -263,7 +263,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
>  
>  	/* public */
>  	tpm_buf_append_u16(buf, 5 * sizeof(u16) + sizeof(u32) + private->policydigest_len);
> -	tpm_buf_append_u16(buf, TPM_ALG_KEYEDHASH);
> +	tpm_buf_append_u16(buf, TCG_ALG_KEYEDHASH);
>  	tpm_buf_append_u16(buf, hash);
>  
>  	/* key properties */
> @@ -277,7 +277,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
>  	tpm_buf_append(buf, private->policydigest, private->policydigest_len);
>  
>  	/* public parameters */
> -	tpm_buf_append_u16(buf, TPM_ALG_NULL);
> +	tpm_buf_append_u16(buf, TCG_ALG_NULL);
>  	tpm_buf_append_u16(buf, 0);
>  
>  	/* outside info */
> -- 
> 2.47.3
> 
> 

J.

-- 
May you live in interesting times.
