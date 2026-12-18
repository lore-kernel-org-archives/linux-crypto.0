Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.93.131.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594254;
	b=L0FK6tRYLyjUS3S169HGucvjkkiBNHJKPdctCxnzbEJvBTY+m8USUyP4ErMb4fOV7tgy
	 hEH9j6xIdqzgtWcijz93+CwFR3a17KTR1agY8x4OBHS87XovBp5IcuNIM2EyoNA+SJKOD
	 VJNJ6kJgDBYmod8RfwX4Hb31uIXlkAqFnEYUz8AcoiBaFWOjKr8H1aAYoNn9GxMHCcYU0
	 QsNGDRAusqYBbGXBrsXVX7cprf2p0E3ZmDEFF4uSW0djAeGu+akRbDxfoGglboNnd0cQr
	 H3F9nOcwc5WHMgwuozJdSRie1Z9UeOTJBnnfcK7YtEkm3/I1kLE6KLSbCNglztUL/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594254;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=DtBzAhwDDdXPYNh55bGmtAo3SBOENkYWrSBkZ8zJYLg=;
	b=nmumgmKf0LgwtO71oq9OTSp4R7ar3LAhH/abMDHta9qK3iLT141/hkfjsuNyQT1Gp22X
	 Y3vuSemAMxOTSn3XWl5eNikr6qBVsiIhsQrHzVxpAkaOop8Mhn5Xcgws3gyjE+Zo3dnvy
	 XVsKlJExe3eyZLA2nIJORnbtY+hGkJHGEgwR/UvIDQpUOjqq0Ym1pKeOPW7Iozm3ysSX3
	 QdJ3VS3Oh0wm00novl0Uh1A5RG4NiuquPgbuXNsnWu6YQzjd5GCUJYZcKtSLTJShQuMid
	 X8pe6AAWS4JY+OQkS2C4IUA3FUiSMtivxK/KY1ERN1cGThCySzOuF7XBXhnCebZQwBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=earth.li;
	spf=pass smtp.mailfrom=earth.li;
	dkim=pass header.d=earth.li header.i=@earth.li header.a=rsa-sha256 header.s=the header.b=SV36kbdT;
	arc=none smtp.remote-ip=93.93.131.124
Received: from the.earth.li (the.earth.li [93.93.131.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01F8606A32E;
	Fri, 18 Dec 2026 11:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01F8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=earth.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=earth.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=earth.li header.i=@earth.li header.a=rsa-sha256 header.s=the header.b=SV36kbdT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=earth.li;
	s=the; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:
	Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=DtBzAhwDDdXPYNh55bGmtAo3SBOENkYWrSBkZ8zJYLg=; b=SV36kbdT7p5f6zPsSvpGNbvgvl
	6V1vAL+jdp56KnutW5k1wGcqmmVL6XxPToTkmr8YCgnUnRpcI+z4X5oSm9KC1HpZYRIzmVK7GI4x2
	CJN+5m3sJjkGAPuVZmMLo7LiY4JnHRBW/pLgyYdD+qNQkz88QndOJ4/lfXpShRa+IMe1TjITTExHK
	mmosdF8NhNwqfiXarDJeydUtxClY0soZv9ZefJ9RgScXm7osl4COd6tjVAyLBVRNgvVAd5taUK06y
	YXT89AItgXXJMR/06XbRD0pSOgDkavW2Ipky46olP3M4iFVZpaxgzDcTGakxcsynGuTPAZRZwvTCX
	LS4w0mKw==;
Received: from noodles by the.earth.li with local (Exim 4.98.2)
	(envelope-from <noodles@earth.li>)
	id 1xeWNc-0000000COua-1W0R;
	Fri, 18 Dec 2026 11:44:08 +0000
Date: Fri, 18 Dec 2026 11:44:08 +0000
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: Re: [PATCH v5 04/38] tpm: Look up command attributes once per TPM
 space command
Message-ID: <ayUciAnW3H9B7EuN@earth.li>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-5-jarkko@kernel.org>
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
In-Reply-To: <20261217235106.2732079-5-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:50:32AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> Validation, command mapping and response mapping each search the same
> command table. Look up the attributes once during validation and carry
> them through both mapping steps.
> 
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Jonathan McDowell <noodles@meta.com>
> Cc: linux-integrity@vger.kernel.org
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Reviewed-by: Jonathan McDowell <noodles@meta.com>

> ---
>  drivers/char/tpm/tpm2-cmd.c   |  4 +--
>  drivers/char/tpm/tpm2-space.c | 50 +++++++++++++----------------------
>  include/linux/tpm.h           |  2 +-
>  include/linux/tpm_command.h   |  2 ++
>  4 files changed, 22 insertions(+), 36 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
> index d58c306f7d93..431f4fa6111b 100644
> --- a/drivers/char/tpm/tpm2-cmd.c
> +++ b/drivers/char/tpm/tpm2-cmd.c
> @@ -766,12 +766,10 @@ int tpm2_auto_startup(struct tpm_chip *chip)
>  
>  int tpm2_find_cc(struct tpm_chip *chip, u32 cc)
>  {
> -	u32 cc_mask;
>  	int i;
>  
> -	cc_mask = 1 << TPM2_CC_ATTR_VENDOR | GENMASK(15, 0);
>  	for (i = 0; i < chip->nr_commands; i++)
> -		if (cc == (chip->cc_attrs_tbl[i] & cc_mask))
> +		if (cc == (chip->cc_attrs_tbl[i] & TPM2_CC_MASK))
>  			return i;
>  
>  	return -1;
> diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
> index 5b0f233db898..2fe9049f5428 100644
> --- a/drivers/char/tpm/tpm2-space.c
> +++ b/drivers/char/tpm/tpm2-space.c
> @@ -221,19 +221,13 @@ static bool tpm2_map_to_phandle(struct tpm_space *space, void *handle)
>  	return true;
>  }
>  
> -static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
> +static int tpm2_map_command(struct tpm_chip *chip, u32 attrs, u8 *cmd)
>  {
>  	struct tpm_space *space = &chip->work_space;
>  	unsigned int nr_handles;
> -	u32 attrs;
>  	__be32 *handle;
>  	int i;
>  
> -	i = tpm2_find_cc(chip, cc);
> -	if (i < 0)
> -		return -EINVAL;
> -
> -	attrs = chip->cc_attrs_tbl[i];
>  	nr_handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
>  
>  	handle = (__be32 *)&cmd[TPM_HEADER_SIZE];
> @@ -247,9 +241,8 @@ static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
>  	return 0;
>  }
>  
> -static int tpm_find_and_validate_cc(struct tpm_chip *chip,
> -				    struct tpm_space *space,
> -				    const void *cmd, size_t len)
> +static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
> +				    size_t len, u32 *cc_attrs)
>  {
>  	const struct tpm_header *header = (const void *)cmd;
>  	int i;
> @@ -275,7 +268,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
>  	if (len < TPM_HEADER_SIZE + 4 * nr_handles)
>  		goto err_len;
>  
> -	return cc;
> +	*cc_attrs = attrs;
> +	return 0;
>  err_len:
>  	dev_dbg(&chip->dev, "%s: insufficient command length %zu", __func__,
>  		len);
> @@ -285,15 +279,15 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
>  int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
>  		       size_t cmdsiz)
>  {
> +	u32 attrs;
>  	int rc;
> -	int cc;
>  
>  	if (!space)
>  		return 0;
>  
> -	cc = tpm_find_and_validate_cc(chip, space, cmd, cmdsiz);
> -	if (cc < 0)
> -		return cc;
> +	rc = tpm_find_and_validate_cc(chip, cmd, cmdsiz, &attrs);
> +	if (rc)
> +		return rc;
>  
>  	memcpy(&chip->work_space.context_tbl, &space->context_tbl,
>  	       sizeof(space->context_tbl));
> @@ -310,13 +304,13 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
>  		return rc;
>  	}
>  
> -	rc = tpm2_map_command(chip, cc, cmd);
> +	rc = tpm2_map_command(chip, attrs, cmd);
>  	if (rc) {
>  		tpm2_flush_space(chip);
>  		return rc;
>  	}
>  
> -	chip->last_cc = cc;
> +	chip->last_cc_attrs = attrs;
>  	return 0;
>  }
>  
> @@ -356,27 +350,18 @@ static u32 tpm2_map_to_vhandle(struct tpm_space *space, u32 phandle, bool alloc)
>  	return TPM2_HT_TRANSIENT | (0xFFFFFF - i);
>  }
>  
> -static int tpm2_map_response_header(struct tpm_chip *chip, u32 cc, u8 *rsp,
> -				    size_t len)
> +static int tpm2_map_response_header(struct tpm_chip *chip, u8 *rsp)
>  {
>  	struct tpm_space *space = &chip->work_space;
>  	struct tpm_header *header = (struct tpm_header *)rsp;
>  	u32 phandle;
>  	u32 phandle_type;
>  	u32 vhandle;
> -	u32 attrs;
> -	int i;
>  
>  	if (be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS)
>  		return 0;
>  
> -	i = tpm2_find_cc(chip, cc);
> -	/* sanity check, should never happen */
> -	if (i < 0)
> -		return -EFAULT;
> -
> -	attrs = chip->cc_attrs_tbl[i];
> -	if (!((attrs >> TPM2_CC_ATTR_RHANDLE) & 1))
> +	if (!(chip->last_cc_attrs & BIT(TPM2_CC_ATTR_RHANDLE)))
>  		return 0;
>  
>  	phandle = be32_to_cpup((__be32 *)&rsp[TPM_HEADER_SIZE]);
> @@ -416,18 +401,19 @@ struct tpm2_cap_handles {
>  	__be32 handles[];
>  } __packed;
>  
> -static int tpm2_map_response_body(struct tpm_chip *chip, u32 cc, u8 *rsp,
> -				  size_t len)
> +static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
>  {
>  	struct tpm_space *space = &chip->work_space;
>  	struct tpm_header *header = (struct tpm_header *)rsp;
>  	struct tpm2_cap_handles *data;
> +	u32 cc;
>  	u32 phandle;
>  	u32 phandle_type;
>  	u32 vhandle;
>  	int i;
>  	int j;
>  
> +	cc = chip->last_cc_attrs & TPM2_CC_MASK;
>  	if (cc != TPM2_CC_GET_CAPABILITY ||
>  	    be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS) {
>  		return 0;
> @@ -525,13 +511,13 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
>  	if (!space)
>  		return 0;
>  
> -	rc = tpm2_map_response_header(chip, chip->last_cc, buf, *bufsiz);
> +	rc = tpm2_map_response_header(chip, buf);
>  	if (rc) {
>  		tpm2_flush_space(chip);
>  		goto out;
>  	}
>  
> -	rc = tpm2_map_response_body(chip, chip->last_cc, buf, *bufsiz);
> +	rc = tpm2_map_response_body(chip, buf, *bufsiz);
>  	if (rc) {
>  		tpm2_flush_space(chip);
>  		goto out;
> diff --git a/include/linux/tpm.h b/include/linux/tpm.h
> index 0f97abc82846..be042af1135d 100644
> --- a/include/linux/tpm.h
> +++ b/include/linux/tpm.h
> @@ -153,7 +153,7 @@ struct tpm_chip {
>  #endif /* CONFIG_ACPI */
>  
>  	struct tpm_space work_space;
> -	u32 last_cc;
> +	u32 last_cc_attrs;
>  	u32 nr_commands;
>  	u32 *cc_attrs_tbl;
>  
> diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
> index 9ea1ee3cbef1..900bb30482a2 100644
> --- a/include/linux/tpm_command.h
> +++ b/include/linux/tpm_command.h
> @@ -258,6 +258,8 @@ enum tpm2_cc_attrs {
>  	TPM2_CC_ATTR_VENDOR	= 29,
>  };
>  
> +#define TPM2_CC_MASK (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0))
> +
>  enum tpm2_permanent_handles {
>  	TPM2_RH_NULL		= 0x40000007,
>  	TPM2_RS_PW		= 0x40000009,
> -- 
> 2.47.3
> 
> 


J.

-- 
Time is an illusion. Lunchtime doubly so.
