Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955162;
	b=cJ0904RYwqQuiIjgYrAEkf88qt2J/qo3HWrOaBdrB9wXuF7vOMOnqtqRLDjyR3RS9kai
	 cPz0dco9Wu/uSHo2VeHvzTwoMduksJwID6NMCtSCWScN22VbLGaqqellXUywXVqTW6Y4P
	 QRAZjPt4RXFfvSIU+f2/+dtCPvYJwEHCR7O8uHGAePhprmIuY9Pyy32AVVc01XmtWAmRe
	 YEowK+Cpv17qYW4IG4yTBf3UdkfU8ON2sQhDbbJoeVBCC2EI7l/61FjysS4MV1Lyi344G
	 fxB3R5oMCuotBYpKH/iOpO820tkkhAcr2N5irL2IHUvODlKt44Xakl8dBOLZGdVnfGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955162;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Nid66JBsrGIYPeKbbeMnVKoBpyyHCS/v9fV711a3v5o=;
	b=t4POTk/V3yfLnWktc58GYwMdPeY+Mck3KeqNjRLavTwzGWESz0/N6QqMZs7C6WxGF41t
	 ZCmKiveepiUsRo0+Xj/hGpKsQmdwMZJOdrSspspEGE6iddJt+s29Ub/np40ovpty5EY5g
	 xoePdIKVBg8SD3ox2nfy+Uxk+bwjnKmieJeQuTpXGiljFzDTbXf0R4Kt1/4epxN2SmQ4g
	 vOv6xpjblQQumZ5OfvQDDcqxZUKo2B3Ijl5Wv8nmqIBD74fy1I1ntcCxSOuOdE3h8CR3Y
	 86fe900HznVsopK43yKxEPg5gKxrk78cftwjT+lLfaCju5Q8GZoVP2nC7gY8alDoi+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CXGygny/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7EF69606A31A;
	Tue, 22 Dec 2026 15:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXGygny/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CCDA21F000D9;
	Tue, 22 Dec 2026 15:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955162;
	bh=Nid66JBsrGIYPeKbbeMnVKoBpyyHCS/v9fV711a3v5o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CXGygny/mLKIdirLWfEYa/ldqflLLgI9+dse7+6eeuxC7mkpPxet5uoi4CPXSwph8
	 HtvZ9Up2uCZ8cDo+fd/pMjxSP6tTP8SHA6ptkUsZPl5JoFZFxdOVHwM6MRfZ5MqOEk
	 YRVGlmsi6hHnAfYL1vKiZVY3MgMq0VM6n6Kkn7uXW+1tOU3ryNPBmUU9GkOIqXBazD
	 o4xCwWZBEqthiSaEDzahFxW60gEkVXdSyJvNtQy5CowRfm1I2yzmTwpxAnFKqnw/KU
	 NDdwqemK7+g9WRMYRjOodPWPQpI1jX61D3Om/brUpO7Cj/jR4ZC1XrRSkVkxdQWtRV
	 Z7E7o9tAKkUwQ==
Date: Tue, 22 Dec 2026 17:59:18 +0200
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
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ayqeVoZXTR-8-1gK@kernel.org>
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
> Many kernels need in-kernel signature verification but do not need to
> expose KEYCTL_PKEY_* operations on asymmetric keys to unprivileged
> processes. Enabling CONFIG_ASYMMETRIC_KEY_TYPE currently does both.
> 
> Make these operations opt-in through CONFIG_ASYMMETRIC_KEY_PKEY, which
> depends on CONFIG_ASYMMETRIC_KEY_TYPE and selects CONFIG_KEYCTL_PKEY.
> Require the new option for the PKCS#8 private key parser. When it is
> disabled, omit the keyctl() callbacks and stop selecting CRYPTO_AKCIPHER
> from the public key subtype. In-kernel verification uses CRYPTO_SIG.
> 
> The Turris Omnia and MOX drivers use their own signing key type. Let
> TURRIS_SIGNING_KEY select KEYCTL_PKEY so neither driver needs
> ASYMMETRIC_KEY_TYPE.

Applied.

Br, Jarkko
