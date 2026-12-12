Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112342;
	b=csJbIa8bLFw6ya6HV5+Ev6FvnWmv5Gy3Fr82WTOdOl5yzkgFCzANlbmOt4TzIhOmW+6B
	 X7KxzoFc4bLv6HT8ZL0KLhIkucgBHWGdXa9YVrX/ZnJumgLxc8e3TBEuq+NM/XAfQJo4f
	 ewVsQB+O9FEHWfvebaOqxUbARlPa3I1n2vV0CuQ51kDGDhp6oaA4Ba+hIiG6Qxm4aj/Ne
	 V+MA3d7SFc3hBL9mVYNdseSestDwsEQLmLJSSz/rfZNqyQlLJ96U5sKcjXMjxQW/54eae
	 Y0PAEJNeL54NMvH1OCjZ89DkGc9sew3LpQ4D0V12yQ73sxLOvQOiVGRvP0cB8ejeVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112342;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TL5AbH40a6/NKEpOJNRSDj1E7D7JtSQ3ASyVuGJ+qTc=;
	b=mfUWEXDabfRz6AtGR8OrxoqWw5WMqL4HQDrNoL+H3HvgyE+f7RaPBmQprLn07gQAFhn0
	 AefqCkVlL/iNC01h1rrHBixzkSZTKSRPv4RoSqSnbaZVG4JtJloxGnN2er7ZuPobpsn3U
	 tqaDBVtad/ZECSSHE2jsLGlXPmIQm2in5g38JW5vcGHHnITMBfPmca/rtmDFvGQFSCqZj
	 6DFl0g/IvG7NzszFVpMB8h5NQexV2dxyA+gdTyyaxOKHh07T/XKjw884fia0P1FsWWyx/
	 KkOQr0kUDRNPxYLq1YOmf1zer5cvvdWudKoRYj8keWNSkPksX96dkDgAoSUyCe5eHMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALacjCIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CAE606A325;
	Sat, 12 Dec 2026 21:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALacjCIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635451F00936;
	Sat, 12 Dec 2026 21:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112341;
	bh=TL5AbH40a6/NKEpOJNRSDj1E7D7JtSQ3ASyVuGJ+qTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ALacjCIPHSd+Jtd+NtewFKGZVWr7BPujsWEz/ebw2E8cKhCl2/ZRQjlHe6yOMJw/B
	 Qq28AahP4sSm3hM7POWpvRgWv4KEjEmU+NVJ/qHiQpP45Hmyk5KnkqJHtzbNiibeTB
	 aXMGeiORe2UhYBTHECLbSvRBfr+DH2MBKd+XddETJSFfj0L9YqYlyMzCrKf7XpXaMH
	 xVUxkjCAq1xvE5qjNBn98EKAd4aX86QvecOlI3i6Iex0L0/0X3h0wIGPXiQ7y3DdP3
	 ggCuTo5nWc5DoLCId9yY8maDeuht9mNBPqWQ2HjUgBpAcyukK0cRXBq7jAU0+FewbA
	 FpOt53iyIoSmQ==
Date: Sat, 12 Dec 2026 13:52:19 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v2] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <20261212215219.GA114276@quark>
References: <20261212212049.3904104-1-jarkko@kernel.org>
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
In-Reply-To: <20261212212049.3904104-1-jarkko@kernel.org>

On Sat, Dec 12, 2026 at 11:20:48PM +0200, Jarkko Sakkinen wrote:
> For the sake of reduced attack surface, make CONFIG_ASYMMETRIC_KEY depend
> on opt-in CONFIG_ASYMMETRIC_KEY_PKEY, which exposes the public key
> operations for the asymmetric keys.
> 
> Updates on affected subsystems:
> 
> 1. Turris Omnia and MOX drivers depend now on CONFIG_KEY_PKEY, which
>    exposes only the public key operations.
> 2. PKCS#8 private key parser depends on CONFIG_ASYMMETRIC_KEY_PKEY, which
>    selects CONFIG_KEY_PKEY.

Thanks.  The commit message still doesn't quite match the patch:

- The option is CONFIG_ASYMMETRIC_KEY_TYPE, not CONFIG_ASYMMETRIC_KEY.

- The dependency is the other way around: CONFIG_ASYMMETRIC_KEY_PKEY
  depends on CONFIG_ASYMMETRIC_KEY_TYPE.

- CONFIG_KEY_PKEY doesn't exist; the new option is CONFIG_KEYCTL_PKEY.

- The Turris drivers don't depend on CONFIG_KEYCTL_PKEY.  Rather,
  TURRIS_SIGNING_KEY selects it and no longer depends on
  CONFIG_ASYMMETRIC_KEY_TYPE.

It would also be worthwhile to state explicitly that this is useful
because many kernels need in-kernel signature verification functionality
but do not need the unprivileged KEYCTL_PKEY_* UAPIs.

> +config ASYMMETRIC_KEY_PKEY
> +	bool "keyctl() public-key operations on asymmetric keys"
> +	select KEYCTL_PKEY
> +	help
> +	  Allow userspace to query, encrypt, decrypt, sign and verify with
> +	  asymmetric keys through keyctl(). Say Y if you use iwd as the
> +	  wireless daemon.
> +
> +	  In-kernel signature verification, such as module and kexec
> +	  verification, does not require this option.
> +
> +	  If unsure, say N.

Decryption and signing are private-key operations.  So "public-key
operations" is a bit misleading in the prompt.  Maybe something like
"Asymmetric key operations via keyctl()"?

Also this would be a good time to be honest about what the kernel
actually provides for these, e.g.:

        Private-key operations are supported only with RSA, and their
        implementation is not hardened against timing attacks.  This
        interface is usable by unprivileged processes, and it is not
        suitable for security-critical use cases.

(If it sounds questionable when stated in that way, that's because it
is...)

> +
>  config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
>  	tristate "Asymmetric public-key crypto algorithm subtype"
>  	select MPILIB
> @@ -37,6 +50,7 @@ config X509_CERTIFICATE_PARSER
>  config PKCS8_PRIVATE_KEY_PARSER
>  	tristate "PKCS#8 private key parser"
>  	depends on ASYMMETRIC_PUBLIC_KEY_SUBTYPE
> +	depends on ASYMMETRIC_KEY_PKEY
>  	select ASN1
>  	select OID_REGISTRY
>  	help

Note that when CONFIG_ASYMMETRIC_KEY_PKEY=n, software_key_query() and
software_key_eds_op() in crypto/asymmetric_keys/public_key.c are dead
code.

In a follow-up patch (or in this one, if you want to expand the scope),
it would be nice to guard them (and the .query and .eds_op initializers
in public_key_subtype) with #ifdef CONFIG_ASYMMETRIC_KEY_PKEY too, so
that ~200 lines of dead code aren't built.

They're also the only users of crypto_akcipher in
crypto/asymmetric_keys/, so a follow-up could change
ASYMMETRIC_PUBLIC_KEY_SUBTYPE to:

	select CRYPTO_AKCIPHER if ASYMMETRIC_KEY_PKEY

> +#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
>  	.asym_query		= query_asymmetric_key,
>  	.asym_eds_op		= asymmetric_key_eds_op,
>  	.asym_verify_signature	= asymmetric_key_verify_signature,
> +#endif
>  };
>  EXPORT_SYMBOL_GPL(key_type_asymmetric);

Likewise, query_asymmetric_key() in crypto/asymmetric_keys/signature.c
has no callers other than .asym_query here.  So it could be made static
and moved next to asymmetric_key_eds_op() under the same #ifdef, with
the declaration removed from include/crypto/public_key.h.  (Deferring
this to a follow-up patch would be fine, if you don't want to bloat the
scope of this one too much.)

- Eric
