Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177780;
	b=B94AjmY3cDAs5zkg4PwDTyB75Bb9fiWImUwkiRqbj+5musr81pN9VVBytfZTIOKhVPBX
	 QrUOVVWKzTWf4CMJdNujll/S0ypNzqp0wD23kwAdGF2PurPHGNWAD3y+fknr3Rh0Roirh
	 yVOm2K7TlMS2yUktG+cnfIlXJZ25tNu6dtvDmCe8TpbhOn1uN4JwwGDfvCAn51sipDj/V
	 2rZjyo8dzG+13dXBqhPIUQ7cZvP+/acTf/+48HrChsyCxuONgMxJxDiPnOkICwCR7vfQR
	 t7RoIOuySoyKKFD9mK909PELDYTrcD1DFVysa6pEzcd1w/A/CPFVaDkIk3lW0hUhiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177780;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Tsaa33QoGpqNX3av4pBaKMLjHPGEWUqQwQAwBzSX5bs=;
	b=c/G2RMGkEtaPqINZkn2ekYraZcNS/4EWlXeU8eeteMqllQUnR2NFrF2qa2SGdsTXAawu
	 W9nJas/5XBKFC3QqoIBohWfR5p63+lfWZpXlggG0vixak9uZD3fA2c8k97sw6E7mmr7s3
	 TgH0oGy/eLWvXVnMzadiGFmwyFfo92rZHTWm+HCrJ22Eu+TqtBnGC/Rb2AbnmXXY0m5g1
	 6es9tQPyBu1lryxsVbhEXUqFDPcS93WZMYicwjQ8fWJH9KdDf8PR7cQwKNOaxrXh6yDy3
	 uw0RQuQ3cEJC/QoB4mb/RrtepQH8VgSHMkjru6xdt8/afKOLlAP/PmhVPt0Eeic6gkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUnNP4wM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 25455606A31D;
	Sun, 13 Dec 2026 16:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUnNP4wM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 061C81F01563;
	Sun, 13 Dec 2026 16:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177779;
	bh=Tsaa33QoGpqNX3av4pBaKMLjHPGEWUqQwQAwBzSX5bs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eUnNP4wM0F0zxf3VkPEBj12L3zQhKKnfsPfQw89iaqVlh5FRRR3f+KoQ8xhSplkuO
	 NgVb1T8h5pISNkLQq3+GsHWKCX5qxATC7A44DXzsh5WveXm6J7FQpoYqlvngp0FfdG
	 O56Kt7PET6dCQTiFCGv3Rv+fdoBz2iJ6ciAJQVRnvhrTqT/zcdI70Fi2FfZW8h3nFF
	 fbQVxbWznxoEgQUcV32DShFrMs3s/DALsRBsOBIbKImy7IhBliRaRNyZieK1U/1yoJ
	 EBOW+ZJks0TiafYEm3x0ZH9nqCskgMIHRNwOXszBA13cFQB0QyW7oDWO4Cxe5451ee
	 w7XEKuxNymraQ==
Date: Sun, 13 Dec 2026 18:00:44 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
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
Message-ID: <ax7BLEG3Y20E9Xbd@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <ax7AKgNVpIftW1u1@kernel.org>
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
In-Reply-To: <ax7AKgNVpIftW1u1@kernel.org>

On Sun, Dec 13, 2026 at 05:56:30PM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 13, 2026 at 11:15:43AM +0100, Lukas Wunner wrote:
> > On Sun, Dec 13, 2026 at 01:26:52AM +0200, Jarkko Sakkinen wrote:
> > > +++ b/crypto/asymmetric_keys/Kconfig
> > > @@ -10,11 +10,28 @@ menuconfig ASYMMETRIC_KEY_TYPE
> > > 
> > >  if ASYMMETRIC_KEY_TYPE
> > > 
> > > +config ASYMMETRIC_KEY_PKEY
> > > +	bool "Asymmetric key operations via keyctl()"
> > > +	select KEYCTL_PKEY
> > > +	help
> > > +	  Allow unprivileged processes to query asymmetric keys and use them
> > > +	  to encrypt, decrypt, sign and verify data through keyctl().
> > > +
> > > +	  Private-key operations are supported only with RSA and are not
> > > +	  hardened against timing attacks. This interface is not suitable
> > > +	  for security-critical use.
> > > +
> > > +	  Say Y if you use the iwd wireless daemon. In-kernel signature
> > > +	  verification, such as module and kexec signature verification,
> > > +	  does not require this option.
> > > +
> > > +	  If unsure, say N.
> > > +
> > 
> > This feels backwards.  I suggest exposing KEYCTL_PKEY in the menu so that
> > users can select that if they have a need for the keyctl API.  Then have
> > KEYCTL_PKEY select or depend on ASYMMETRIC_PUBLIC_KEY_SUBTYPE.
> > 
> > >  Config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
> > >  	tristate "Asymmetric public-key crypto algorithm subtype"
> > >  	select MPILIB
> > >  	select CRYPTO_HASH_INFO
> > > -	select CRYPTO_AKCIPHER
> > > +	select CRYPTO_AKCIPHER if ASYMMETRIC_KEY_PKEY
> > >  	select CRYPTO_SIG
> > >  	select CRYPTO_HASH
> > >  	help
> > 
> > This would also become clearer if written as:
> > 
> > 	select CRYPTO_AKCIPHER if KEYCTL_PKEY
> > 
> > ... because it makes it obvious that encrypt/decrypt operations are
> > currently only needed by the keyctl API, whereas any in-kernel usage
> > is constrained to sign/verify operations.
> > 
> > > +++ b/crypto/asymmetric_keys/asymmetric_keys.h
> > > @@ -12,6 +12,3 @@ extern struct asymmetric_key_id *asymmetric_key_hex_to_key_id(const char *id);
> > >  extern int __asymmetric_key_hex_to_key_id(const char *id,
> > >  					  struct asymmetric_key_id *match_id,
> > >  					  size_t hexlen);
> > > -
> > > -extern int asymmetric_key_eds_op(struct kernel_pkey_params *params,
> > > -				 const void *in, void *out);
> > 
> > Making this function static and removing the declaration from the header
> > could be a patch of its own to avoid distractions in this patch.
> > 
> > > -/**
> > > - * query_asymmetric_key - Get information about an asymmetric key.
> > > - * @params: Various parameters.
> > > - * @info: Where to put the information.
> > > - */
> > > -int query_asymmetric_key(const struct kernel_pkey_params *params,
> > > -			 struct kernel_pkey_query *info)
> > > -{
> > > -	const struct asymmetric_key_subtype *subtype;
> > > -	struct key *key = params->key;
> > > -	int ret;
> > > -
> > > -	pr_devel("==>%s()\n", __func__);
> > > -
> > > -	if (key->type != &key_type_asymmetric)
> > > -		return -EINVAL;
> > > -	subtype = asymmetric_key_subtype(key);
> > > -	if (!subtype ||
> > > -	    !key->payload.data[0])
> > > -		return -EINVAL;
> > > -	if (!subtype->query)
> > > -		return -ENOTSUPP;
> > > -
> > > -	ret = subtype->query(params, info);
> > > -
> > > -	pr_devel("<==%s() = %d\n", __func__, ret);
> > > -	return ret;
> > > -}
> > > -EXPORT_SYMBOL_GPL(query_asymmetric_key);
> > 
> > Moving this function around and making it static is another distraction
> > and also not mentioned or explained in the commit message.  All these
> > cleanups could be put in a separate patch for clarity.
> > 
> > Thanks,
> > 
> > Lukas
> 
> Open for discussion. No rush with this. I'm pretty unopionated when it
> comes to this patch.

Not 100% true actually, my "lowest common denominator" opinion would be
split pkey operations but that is of course all there is to this patch.

Lukas, would it make sense for you if I split this into debatable and
less debatable patches?



Br, Jarkko
