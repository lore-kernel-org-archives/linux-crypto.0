Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963442;
	b=AqqvWBJA/MsIYEp7Rjs/OWHfMU4je6wt8pnuE/FrPM+vHEAdBu8ILj8nMlAL74KEnSig
	 YCloV5JcJRyVsjjMnz3ys2nQvnviaseoBx4LZhecUI/IYTj5BK5JL7SPKKuN7kgA8SAmG
	 4IB4PlEJBtilqmoPfDsomZfr3RusjxpUUTaBRwce6SqOP5ItUnuH1ZyurifQoX6VLG/aH
	 vKn/GP4nQ77/wZnbVSH0GNYj72BwSB8Od4iwVVjQHBAd/H67Q90WFgE36poSEoO7gWlGg
	 xSSPPe2Nd076VhR+fX2f8PaJbrQp3DwSsPljrb3Pbb0nRjefG9dm2rZYvMHIBtTrn8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963442;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HvEO9BHNflZBFo2lwNCUNI4cZbfupoP5WkH1yT56qdo=;
	b=ExHAnEChKk/AvQqav+PI/+PBOiWplOMUcUy56apuJUAjhDrMoihc3XCSqOxLLrcydFqN
	 dRLkzpxXtC6pQ7DZxm/2AeLKFqepEniQO38XzKJWTxxb74KaXs0+uomzCY4QxpDbRJHOA
	 8viSVbUPElsu8tOPDIdWqCoO5xV5sxYnl37ofPb3SlpkmuqXlMVXQaIPCZpzBYAUQM6f/
	 4bS8zVvutRkjlixYTg4ty+Okz7RAy8NtXPVn/vJdpC48HURKiZPZOu4ezRGWA64Vo89Yr
	 DuqShv10gh+3CXmwB2RFPGXrpZ2GhbDmkC1x9Ld7h7DyQmPxI9GU037H/yakSq8t1hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGUmeY9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64323606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 18:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGUmeY9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217C21F000D9;
	Tue, 22 Dec 2026 18:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963442;
	bh=HvEO9BHNflZBFo2lwNCUNI4cZbfupoP5WkH1yT56qdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aGUmeY9ffBCCgKInq9wYw0oNroDb3DkD6MTJvJk10QQkwLVOZdw9tYvC3yvLA/rOI
	 7bJpZr4nhrKk1zOx+lEN7vwcUAkVDHGB4kgBpraloPBahI2ZjTrG1iJSmgzB5W5wHn
	 IwLda39VZKArKf/1BBw9ZXG/FLdpzbWHtiNjAT0xnsiSKcYbwC+VnW99sVVbYywAWx
	 C/nlYua93pBrp8hMP7gvjd/QZmnHvuNJOuBOqtGA9P73aJcA5op1W7XXBhSW18nXSP
	 o3DBVYCXPcP0Y95F1rQGktfgGk4T4FTi8/xCYUFxgzSlrn8p7hyoCBJV2PX8EYY7eZ
	 gnoiVYB3AOIKg==
Date: Tue, 22 Dec 2026 18:17:20 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Torsten Schmitz <git@torsten.dev>
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH] crypto: af_alg - allow gcm(aes) for priviledged processes
Message-ID: <20261222181720.GC817903@google.com>
References: <2a839e6e-b398-4a48-bb5d-43961a73de65@torsten.dev>
 <20261222174728.GA817903@google.com>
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
In-Reply-To: <20261222174728.GA817903@google.com>

On Tue, Dec 22, 2026 at 05:47:28PM +0000, Eric Biggers wrote:
> On Tue, Dec 22, 2026 at 03:36:43PM +0100, Torsten Schmitz wrote:
> > This patch was suggested by user loqs on the archlinux forum, after I
> > reported not being able to connect to an EAP-TLS network with iwd.
> > 
> > I have confirmed that this patch lets me connect to an EAP-TLS wifi with iwd.
> > 
> > Other users of ell may also make use of this, but all
> > reverse-depends of ell I found have CAP_NET_ADMIN too.
> > ---- 8< ----
> > iwd uses aead gcm(aes) for EAP-TLS.
> > 
> > Commit 2f204fe718f5bf5 "crypto: af_alg - Add af_alg_restrict sysctl, defaulting to 1"
> > restricted the AF_ALG interface but intended for common uses cases such
> > as iwd to continue working.
> > However iwd's use of gcm(aes) for TLS was missed.
> > 
> > Suggested-by: loqs "https://bbs.archlinux.org/profile.php?id=80022"
> > fixes: 2f204fe718f5bf519013cc2536ad7bb2cbb51661
> > Signed-off-by: Torsten Schmitz <git@torsten.dev>
> 
> A fix for this was just merged for v7.5-rc1, see
> https://git.kernel.org/linus/5e45c3caf22d0799
> 
> It has 'Cc: stable@vger.kernel.org', so it will get backported to 7.4 shortly.

For context, "gcm(aes)" is used by iwd only indirectly via libell's TLS
support, and only for EAP-TLS networks, which is how it got missed.
(And the iwd maintainers didn't know it was being used either.)

Regardless of this fix that has been merged, though, users of iwd really
should also consider that iwd has seen no development work in 9 months.
No one seems to be responding to bug reports in it, including security
vulnerabilities.  Many such reports can be found on the iwd mailing
list.  See also
https://www.phoronix.com/news/Intel-IWD-Nine-Months-Nothing

iwd's design has always been very fragile and prone to breaking as well.

I would strongly suggest that users of iwd switch to another wireless
daemon.

- Eric
