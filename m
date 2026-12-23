Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054907;
	b=weBRyxPsRFCdWncBZlie4d8mx7HLy1us/Vg7YVYQ/MeCYaqcCK3dLq8AvVBkaxHAvEYT
	 PhyOJEBIrpUvbDy/P47VnzgbGvmt5bKmH1VdXsHwf4ZdBRkL2fRjKQSLWZLWtBLnbxoAq
	 eChhxqEjFqadh2hCs/iVw2W+OcSOGhTjeyU9lBb2vzRcii7Q49Rf55JIrbobXurEo+NEv
	 ZqzTRxRw2jb+Gj9CBabetMZnWh9iaZJyZM0SnLeJk9EUfM717iNH2AXuNpZcyhkstGKoO
	 C+QKyhtkDmDXwYw1nWSjhNhmkKUPd+5zwVxDO5xHLnS8e6F285NIbxtLi7BB11YwBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ggFsEOyE66WqL5Va+x4UcmVgyiPEhc1w/wvicQjQRAI=;
	b=qo9IuXZWxPVwWS5wBMDYbi/yPMWsH5NsQAaxBZvk3NvqXfr9B2omGI5dSWWEm+qNQpzg
	 mdmq7PhozgikUdsd5gi/gqnop/gKp9UgHSJBHVps0Hw+txw5GmGiNiu6Xjz0Zb+dzPflE
	 ErxePWjvVe0odQAH/xjIK4ZfoyjPO4O7XiMRpHSmkKLW2OqxRS9raFl+eMJjM1MK/bGVF
	 3+1tNvplYBeDnYzx70Y1wZFga78pF5aZJCOxOArWMFk825bAOP85OcOmom7eP17FBdgM/
	 4ffkkI33vhhhv8mYxlCQDw+DJcWT22YAmOt/UpcfZWBvYbKxR7Wf4cO5lYS078ibHNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKEweTxN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E00606A33B;
	Wed, 23 Dec 2026 19:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKEweTxN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5EF51F000DA;
	Wed, 23 Dec 2026 19:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054907;
	bh=ggFsEOyE66WqL5Va+x4UcmVgyiPEhc1w/wvicQjQRAI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hKEweTxN/6TLwLcGooJwYubMEVPYOfW9K0nTL6Ef1/TC28owpL4+zBWpoB7cQStkX
	 vuyquoHnwWMdCc3Ncqi2vND6icg/soNPsvfYq/s8yJDmIzEJ5WacGj8DY53Bg1q1L0
	 dq2PujzeM3u3FSeGarcgPF/pqN+PHrDp74LaOLDt2SqnzQgaBPeDIyGfhSKPoC0GK+
	 eTq/WAOozGT9GDJ0bY/gp8Do1J7epPvUd7wOzpIScvP91JVgi0MK+n5zms2clp2sIn
	 xfMWWnBCp7bquyCFNruWP4DutxaLg+14X7hjh1zAEQu9bWsSi+fx1nCLYBecywkJPn
	 kim/kleTNh0Xw==
Date: Wed, 23 Dec 2026 11:41:45 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH] tools/testing/crypto: Remove unused chacha20-s390 test
 module
Message-ID: <20261223194145.GA6642@quark>
References: <20261223030037.45272-1-ebiggers@kernel.org>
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
In-Reply-To: <20261223030037.45272-1-ebiggers@kernel.org>

On Tue, Dec 22, 2026 at 07:00:37PM -0800, Eric Biggers wrote:
> When the s390 implementation of the ChaCha library was added in v5.19, a
> standalone test module was added to test and benchmark it.
> 
> Now that the ChaCha KUnit test suite serves that purpose, this
> architecture-specific test module is redundant.
> 
> Also, it's been broken since at least v6.18, since it hardcodes skcipher
> driver names that were changed in v6.18.  Indeed, this test module isn't
> wired up to anything; it most likely has never been run after its
> initial contribution in v5.19.
> 
> Remove it.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This patch is targeting libcrypto-fixes.

Applied to libcrypto-fixes.

- Eric
