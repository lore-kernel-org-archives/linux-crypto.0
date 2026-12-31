Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675663;
	b=3HM3PM7ZXDi6gW8WOF8GdtOajxzUiFUoqx8wyhQ2wootIWZvKMbeovnQszZEXnlYpvMh
	 ACAgBUQTDYnHmd8ZvbFQDfV6ZhJnVVDZ2T4vW/L1YveolENa8oJ/RZO3RjxTM6DIxpFX4
	 ydpl9AlKlr9EFjQxpVAzDhKOyK1o7DgzXov9Uh/w+g9GE1nmFAXWSD1ZvePpiZWeUB1lC
	 SoV7mAjXBiUyqBzhTCSDUMGQYifhQvj8dRthaFo01dNKvfZqH939UzSxXMzal+JvHer4/
	 +b9DMc+LEA53f2l9ekj8OGQORdKwXuOqKforkwgZJFmCmu9Oo191nt2734szsiXHs0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675663;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JrUOK+q1qZHtjKT//dvnUM++mlqbjtBSWxa0OIPCpfs=;
	b=1z7Q5ABtxKsyNtNKXc8XzRI/Qsn5joBXiH+8e7OWPs4P6F2V3u1MKv1gWl7Zvd1ZRjJQ
	 492PhItu3OBX3Kgpe5b5Jp/q0L0MDEMGf9A4o7+1wANxBlwTnKCSoSHFwdDKYyGdyvOrR
	 Nvlj3jZMLqcxrFHyQnkPFrwVo1EnfUPSLStwtadmPUe4x6e6OOV7bEj/eNKQSoFP8hkeD
	 Zt2rUNUeyNZahq+a1nlVgwIdRv7hBVWAY4wWy373AVmKwV71CHC+Jt6jmLMikJ0W5nl8i
	 WgD7O/yjvDecfFoSzfdtPNHyE38l1NZvhZ+qO+1IHAEOn+y3VP6WApNhwHWNQQJIpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PacP/6U7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C02B606A31F;
	Thu, 31 Dec 2026 00:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PacP/6U7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7C31F000DA;
	Thu, 31 Dec 2026 00:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675662;
	bh=JrUOK+q1qZHtjKT//dvnUM++mlqbjtBSWxa0OIPCpfs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PacP/6U7ec0LnKnaXSGrxFDNmsZGR9JfxfySAEn4l6Nu0Jn5M2Kxib4o7Z4tWTtzE
	 icVSLmHR+4EgihfDaaEm+QWw6Trr6HvJQo+XP/luBdcYRH3Op8arbGYgdizV/98otC
	 eSAJ5hqLpTe8hNPk8EO6FLjYYLBlQQ64O+w6QbksePZ5lkPEiVb71YRBTxSl9Jha91
	 9zX254WGWShaBnIbkShWChVdUuCvEp0D4o7QjufQZWnTn6jCZoLunQY5Tey36v8Dq0
	 uumy6bAuXW9LOKW0Bc7MXV0VTx0d6Z3bUDwyZb31MNfa/FnS7PWVONDNVPYkkmZT0w
	 KXpcjX8QyLY1A==
Date: Wed, 30 Dec 2026 16:07:40 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
	Breno Leitao <leitao@debian.org>, Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into
 lib/crypto/
Message-ID: <20261231000740.GA139478@quark>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261229203230.21820-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261229203230.21820-1-laveeshb@laveeshbansal.com>

On Tue, Dec 29, 2026 at 12:32:30PM -0800, Laveesh Bansal wrote:
> On dm-crypt with the workqueues off XTS was no slower. ESSIV reads with
> 512 byte sectors were 6% to 7% slower.

If it matters enough, we could add a template-free implementation of
essiv(cbc(aes),sha256) to crypto/aes.c.

But IMO we should not nitpick the performance of obsolete stuff like
this.  ESSIV is obsolete, as are 512-byte sectors.  What matters is
AES-XTS with 4096-byte sectors.

> I checked sashiko's Kconfig point on patch 15 and it holds. I ran
> olddefconfig on a minimal config with DM_CRYPT and
> CRYPTO_AES_ARM64_CE_BLK and got neither CRYPTO_AES nor CRYPTO_XTS. I saw
> no such problem with a config based on the arm64 defconfig.

kconfig backwards compatibility is not guaranteed, and transitional
symbols are cruft that have to be cleaned up later.

A lot of algorithms have already been migrated in previous releases
without transitional symbols, with no complaints.

I just recently added one for the x86_64 AES-XTS case, since that's the
most likely to affect end users.  That makes LLMs think they need to be
there in every case.

I would suggest it's worth it in other cases only if a human (such as
one of the arch maintainers) actually asks for them.  Note that this
series already takes care to update most of the defconfigs.

- Eric
