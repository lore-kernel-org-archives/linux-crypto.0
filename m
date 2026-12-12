Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111714;
	b=xpWYMB3AMxM1Pu2KP5obTI9+KMWTrFKuu86/bCDpAQxI1NaTX9NREGtZWSbvzI3OzKoJ
	 P7Mr97vPFc5HZdiU4xgOOkJHOgABX6fYsCgz+4PH5lzVYmQNeE4zR0VwgzGGVMq9LOrqh
	 xnx3bsn2RMXxBg6zN1mHI28XuKbDu6G5G9imsv3m/6JKT/59WnXLdmsWov6E9bnpBx6zD
	 NB1GaxHVBj+5D5jPsXlXQczOZf0ibL5oc7bwdD5V4HckjcqwQEYuMVRbO3Jtgb9Y8OKbi
	 te78pHc2AOErlIhZA5oi3DteV9WXbLNveT1MZOGihFwQfNdy9oaGSJBkgb9n7Kc9U5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111714;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8eCiLDGHdM8m7SPNP4mQKncU/jDS+WwjTVCNpHvh1GM=;
	b=ZlyL7jCZohWTGDkrs7t/sY8vA8MU6hs7XI+dCz+4mnfhZbY/Jt99wfF1ovLoSRmVJuoA
	 vhN9c32mCMAZngRLMqqnmHlcVYdL+UE7mT537ezjgZ1MD3pK02RUZ86Q4HkE3EH4MMHdJ
	 TzBZbwVHfS/SFpWj4F+QCvFm2AQKRAptz1WZTGi48AdZk1vUj7aVE2MfIobfYX/RRAjPC
	 51H22g7jsISKh31wBf2EEK+R0KWkskoujOaZphLOAPdMEmqqpfFlABQV3TmO7jQKUCyD0
	 PAqKCDPy9phaxKPxbGtm/ItTFLUIP3PT/sOYz8tTXzurEYwn8qGFKKsH7H+hzNhQZ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbM8VL99;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3AEB8606A31A;
	Sat, 12 Dec 2026 21:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbM8VL99
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3E9F51F01562;
	Sat, 12 Dec 2026 21:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111713;
	bh=8eCiLDGHdM8m7SPNP4mQKncU/jDS+WwjTVCNpHvh1GM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SbM8VL99rMsioyMJ3j7+P2TmqseOg2dIdhi+JKcXpSI7dxkxK+m5VK/7feGojCT72
	 Pnd4A9Mb9sPEBhAlRi7rDcAKlkTZ5uC5nY+Gp+5XNO4hUbeViOz27K7dwPKdBTxkhi
	 JAD2Seyfn7z42dL6caRqRcxj+h0okKsnTdIb6klZe2ijYLRJrB/zMHzJyti67w8rlE
	 YZNF0ILYIS1GrbYReHkBEQ1gFL4KJeQbaITTaGgDO/nYFp1V66MHvLzas6miCtuEuV
	 FgEQTlujfOpOYz28THp6KA3Vrueqg4WD8FBcK7KNVgTYOYlZbi0cIdqzW3IZJsx6pb
	 hNgcmVfTORatA==
Date: Sat, 12 Dec 2026 23:39:06 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH v2] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ax2--p0SbOBQfg53@kernel.org>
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

I'll address low Sashiko issues later, and send one more iteration, so
need comment on those.

Anything else is open for comments.

Br, Jarkko
