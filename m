Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177522;
	b=CdQEO2alCGlSz9iRETF/VHz/PH+ilhdyWk0t/cCLUWybD/CddIyS7lf7CtGtpXX5OFVM
	 fKwN+E37OU0SBBpe5ZXPFjBFZ3YobKupH/Uh2VK9CjdImz/W7VdZsyiFKxJP6LC5eM9WB
	 ZwMpq4TjtbeRALZFkjrTtqf3aDyiWKjsXdpzTuaKABUEUynuXb7EM/aBpBNAm/Qif7GkH
	 SS2au5WUkrZeS93gQYrzkWQjewFo3ti3xoQcnsQyBUPhOzx22XbArFZosksD9FFDUntDz
	 pceJfYlMJ/UZJ6OR9TmZEWUZtGwDfm7eeX2NZkHoQ+RlmvqP68pGkMQiHXkILMRVNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177522;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BuTDay/1Oai4hLAHV0f5YMqMQkIWrRlEt2zeoS5mdDs=;
	b=uyGTCgGjkLQ9udmtTvO6OQ9DIbAK0RtAn+zsCE9kGavC+hcH0BYO53NWiw1Q5QSDrL5I
	 90BvGf5G09UoxQjB64W0pTDilJArJ8soj9bC4ATP9Dpsw2kYcRMM7dIl9Vr9iRiVfEGYh
	 r/n8Hf0t3/2AEXeEnJGrGOMBHFZ1/imH8y5/eTLzjZmUBtEaSmDMq1+bdXI6WGMoISts3
	 VWUUZvGMKqQ/cUz5pHbXoYxFDoXBqqHw+Uh7sT/vUqMI5I0be1R29k7mVxdl8y9ChZt70
	 M3OzrOV3vwyW6g1o8TrD2NsL9le6fFD8gZxWnnfsimpMZisB76hW1z35lluTi20iAHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilFfxZ8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 709B0606A338;
	Sun, 13 Dec 2026 15:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilFfxZ8J
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BF2791F01566;
	Sun, 13 Dec 2026 15:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177522;
	bh=BuTDay/1Oai4hLAHV0f5YMqMQkIWrRlEt2zeoS5mdDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ilFfxZ8JewOkKObo4hBkzV0JKtHe6rSge5vcRGM2RtmrYcpgiofPaCgnbPnZIU7jw
	 2bLYyQV6ktLgNpspYA0yhTl3ZioXX46HtyvYojIO2oaAKAl3C49fTPsKMUtvgeCprq
	 80GbZzo0dXBqPSFRniWGW2MB/umdBsW7O7Iy+rWCp+fxlr4p0rdhsH5aPPTUlmsVoU
	 LVzTuCafcYMWx1gVJGvsmdAbhmikjCMhZMTDospZwHPfhxtG8TaRi0qyEEC3ElHLgO
	 uleVHjEeBKnudm46Oj6zZIhBwm58TBwS7et0QBvawYc49zV0BGx9CTbl4CCQDnYUlB
	 T8vKjvg1j/Q9w==
Date: Sun, 13 Dec 2026 17:56:26 +0200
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
Message-ID: <ax7AKgNVpIftW1u1@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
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
In-Reply-To: <ax5wT1ZmN5pjNR4C@wunner.de>

On Sun, Dec 13, 2026 at 11:15:43AM +0100, Lukas Wunner wrote:
> On Sun, Dec 13, 2026 at 01:26:52AM +0200, Jarkko Sakkinen wrote:
> > +++ b/crypto/asymmetric_keys/Kconfig
> > @@ -10,11 +10,28 @@ menuconfig ASYMMETRIC_KEY_TYPE
> > 
> >  if ASYMMETRIC_KEY_TYPE
> > 
> > +config ASYMMETRIC_KEY_PKEY
> > +	bool "Asymmetric key operations via keyctl()"
> > +	select KEYCTL_PKEY
> > +	help
> > +	  Allow unprivileged processes to query asymmetric keys and use them
> > +	  to encrypt, decrypt, sign and verify data through keyctl().
> > +
> > +	  Private-key operations are supported only with RSA and are not
> > +	  hardened against timing attacks. This interface is not suitable
> > +	  for security-critical use.
> > +
> > +	  Say Y if you use the iwd wireless daemon. In-kernel signature
> > +	  verification, such as module and kexec signature verification,
> > +	  does not require this option.
> > +
> > +	  If unsure, say N.
> > +
> 
> This feels backwards.  I suggest exposing KEYCTL_PKEY in the menu so that
> users can select that if they have a need for the keyctl API.  Then have
> KEYCTL_PKEY select or depend on ASYMMETRIC_PUBLIC_KEY_SUBTYPE.
> 
> >  Config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
> >  	tristate "Asymmetric public-key crypto algorithm subtype"
> >  	select MPILIB
> >  	select CRYPTO_HASH_INFO
> > -	select CRYPTO_AKCIPHER
> > +	select CRYPTO_AKCIPHER if ASYMMETRIC_KEY_PKEY
> >  	select CRYPTO_SIG
> >  	select CRYPTO_HASH
> >  	help
> 
> This would also become clearer if written as:
> 
> 	select CRYPTO_AKCIPHER if KEYCTL_PKEY
> 
> ... because it makes it obvious that encrypt/decrypt operations are
> currently only needed by the keyctl API, whereas any in-kernel usage
> is constrained to sign/verify operations.
> 
> > +++ b/crypto/asymmetric_keys/asymmetric_keys.h
> > @@ -12,6 +12,3 @@ extern struct asymmetric_key_id *asymmetric_key_hex_to_key_id(const char *id);
> >  extern int __asymmetric_key_hex_to_key_id(const char *id,
> >  					  struct asymmetric_key_id *match_id,
> >  					  size_t hexlen);
> > -
> > -extern int asymmetric_key_eds_op(struct kernel_pkey_params *params,
> > -				 const void *in, void *out);
> 
> Making this function static and removing the declaration from the header
> could be a patch of its own to avoid distractions in this patch.
> 
> > -/**
> > - * query_asymmetric_key - Get information about an asymmetric key.
> > - * @params: Various parameters.
> > - * @info: Where to put the information.
> > - */
> > -int query_asymmetric_key(const struct kernel_pkey_params *params,
> > -			 struct kernel_pkey_query *info)
> > -{
> > -	const struct asymmetric_key_subtype *subtype;
> > -	struct key *key = params->key;
> > -	int ret;
> > -
> > -	pr_devel("==>%s()\n", __func__);
> > -
> > -	if (key->type != &key_type_asymmetric)
> > -		return -EINVAL;
> > -	subtype = asymmetric_key_subtype(key);
> > -	if (!subtype ||
> > -	    !key->payload.data[0])
> > -		return -EINVAL;
> > -	if (!subtype->query)
> > -		return -ENOTSUPP;
> > -
> > -	ret = subtype->query(params, info);
> > -
> > -	pr_devel("<==%s() = %d\n", __func__, ret);
> > -	return ret;
> > -}
> > -EXPORT_SYMBOL_GPL(query_asymmetric_key);
> 
> Moving this function around and making it static is another distraction
> and also not mentioned or explained in the commit message.  All these
> cleanups could be put in a separate patch for clarity.
> 
> Thanks,
> 
> Lukas

Open for discussion. No rush with this. I'm pretty unopionated when it
comes to this patch.

Br, Jarkko
