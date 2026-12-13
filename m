Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156953;
	b=pqrEzXhbfp2YPY4DJ9FUS1muXcsjpjvVgTUIu+NXFPN9G9XiYv4X2YynT9ezeVEfBtj6
	 JE5Wx1HcHa190zDrOVYUxvPH+aTnnWgv6Lunz/vi9ApDTEi8wK2vqj24Ul0p1G/HGGx9m
	 cVOpoceqaG2tV5rWEVQNH1y3frxaTqDBGoD+/VtOCuZJc136a3hU1coIOVBQkw5CUr+2y
	 xJEOHPyCsMaZ0whVjzJdwmDBa3gM0kD6dpPfdt3D7e9WJdp2G3DNWQfE1g/ZDfTLXc/eT
	 VEIr8k+U+z7NPOvPOltWfDEq4b8FqcsNr6Rrm4m7Saywt9dsXdgPEhYPrtI9BIZzfKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156953;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PJjIL6pHYMpxEkquC15as07Jb1EVmkXim0E9Ja6APi0=;
	b=K+KTL4LUGFZy+8VETk/Fuep8Pn+YV+njyyiPCr2MGUOCUwiMxqZVywWv2wZPgOUfT2tl
	 PqaBX/SHHJlcCAtXK4RHBxIWIU7TgaAMXWhjyrmGl2uhRwGOq7mB5ciw1iHxIUzAdgmMH
	 HwsrkUt9w0t9C4ONg3N/qpixhC/RompjV1o+UWnu2kqgBRHS0V1Fs6pKUJRCFYoApD0v+
	 3N/od1+U1NPzHXR+9hhwTMz5wDaeK4hjlF8UjiYpPgxfBWRgJSWAofyUDSao3zOLILOc7
	 p1/IHYoOaLU7zYZmiRyYUQI1d7Hb8pcK9nfwO5K2EqDH74dfy8/N6p9ohNIk7Iycv5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4DD606A68C;
	Sun, 13 Dec 2026 10:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4DD606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 7B9ABE97;
	Sun, 13 Dec 2026 11:15:43 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 18DB76010EAE; Sun, 13 Dec 2026 11:15:43 +0100 (CET)
Date: Sun, 13 Dec 2026 11:15:43 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ax5wT1ZmN5pjNR4C@wunner.de>
References: <20261212232652.4115402-1-jarkko@kernel.org>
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
In-Reply-To: <20261212232652.4115402-1-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 01:26:52AM +0200, Jarkko Sakkinen wrote:
> +++ b/crypto/asymmetric_keys/Kconfig
> @@ -10,11 +10,28 @@ menuconfig ASYMMETRIC_KEY_TYPE
> 
>  if ASYMMETRIC_KEY_TYPE
> 
> +config ASYMMETRIC_KEY_PKEY
> +	bool "Asymmetric key operations via keyctl()"
> +	select KEYCTL_PKEY
> +	help
> +	  Allow unprivileged processes to query asymmetric keys and use them
> +	  to encrypt, decrypt, sign and verify data through keyctl().
> +
> +	  Private-key operations are supported only with RSA and are not
> +	  hardened against timing attacks. This interface is not suitable
> +	  for security-critical use.
> +
> +	  Say Y if you use the iwd wireless daemon. In-kernel signature
> +	  verification, such as module and kexec signature verification,
> +	  does not require this option.
> +
> +	  If unsure, say N.
> +

This feels backwards.  I suggest exposing KEYCTL_PKEY in the menu so that
users can select that if they have a need for the keyctl API.  Then have
KEYCTL_PKEY select or depend on ASYMMETRIC_PUBLIC_KEY_SUBTYPE.

>  Config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
>  	tristate "Asymmetric public-key crypto algorithm subtype"
>  	select MPILIB
>  	select CRYPTO_HASH_INFO
> -	select CRYPTO_AKCIPHER
> +	select CRYPTO_AKCIPHER if ASYMMETRIC_KEY_PKEY
>  	select CRYPTO_SIG
>  	select CRYPTO_HASH
>  	help

This would also become clearer if written as:

	select CRYPTO_AKCIPHER if KEYCTL_PKEY

... because it makes it obvious that encrypt/decrypt operations are
currently only needed by the keyctl API, whereas any in-kernel usage
is constrained to sign/verify operations.

> +++ b/crypto/asymmetric_keys/asymmetric_keys.h
> @@ -12,6 +12,3 @@ extern struct asymmetric_key_id *asymmetric_key_hex_to_key_id(const char *id);
>  extern int __asymmetric_key_hex_to_key_id(const char *id,
>  					  struct asymmetric_key_id *match_id,
>  					  size_t hexlen);
> -
> -extern int asymmetric_key_eds_op(struct kernel_pkey_params *params,
> -				 const void *in, void *out);

Making this function static and removing the declaration from the header
could be a patch of its own to avoid distractions in this patch.

> -/**
> - * query_asymmetric_key - Get information about an asymmetric key.
> - * @params: Various parameters.
> - * @info: Where to put the information.
> - */
> -int query_asymmetric_key(const struct kernel_pkey_params *params,
> -			 struct kernel_pkey_query *info)
> -{
> -	const struct asymmetric_key_subtype *subtype;
> -	struct key *key = params->key;
> -	int ret;
> -
> -	pr_devel("==>%s()\n", __func__);
> -
> -	if (key->type != &key_type_asymmetric)
> -		return -EINVAL;
> -	subtype = asymmetric_key_subtype(key);
> -	if (!subtype ||
> -	    !key->payload.data[0])
> -		return -EINVAL;
> -	if (!subtype->query)
> -		return -ENOTSUPP;
> -
> -	ret = subtype->query(params, info);
> -
> -	pr_devel("<==%s() = %d\n", __func__, ret);
> -	return ret;
> -}
> -EXPORT_SYMBOL_GPL(query_asymmetric_key);

Moving this function around and making it static is another distraction
and also not mentioned or explained in the commit message.  All these
cleanups could be put in a separate patch for clarity.

Thanks,

Lukas
