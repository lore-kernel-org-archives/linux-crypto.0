Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611233;
	b=S2omdXBgGV+18brmXcXYSvwRr60r3RNedFmfDaCZmc8uqqX3hYrgwCUKdWsZjR+wiBc4
	 OefJ7Mf1ixL4xoKnVtdzbJ2oLChcLozG59AScambQOG11jHfH5RAVXWCvrA/gWcvsAqfn
	 jOjmqZFFcPSlP+xKpACZZNWvsiZ+sPGqxE/yAxy8JbocgrgO1WOW5GK2E2H0zBrZPnbdk
	 Tz8ctVH0TkPI8JYuV9IYz0n799DOsz2V5Ii9sjV4c72irDiFnc8mQW1hQqp9B2HzdV95s
	 h+NjokVGDDY+81f9cYP3WX/3GnDv4CKCAsD9myO/ln/+evWBr9JpbYnmlRdq5xbmO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611233;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hh5MCKymAT5GqHqGoI0Gj1SOeeBW8hBLUnYgZw3lTe4=;
	b=GQZ8R8O+zwynZA32Cj27PwyQpcvcR50NnoqtdESW5f8qGfDZPcUvEpoBzc3R40ipDQAY
	 cotjLgB/x1993M/W7v09b8+lSqDGhfNyWARyeLUDIfB10STWpfyJzM4aUt4BVQZ00r5PM
	 SgloMew8J8sqn6Gi/U2qcltMaksvrML/ElGsCh9vgHdRraQdOtctNxES/5Y17+ONxGMEk
	 Ay83omH5I08t+F0OHkPO/6Yf04lzZtG4ytgAhArXlu1qyGOXYheFnFAbMpgmWa8n4If7L
	 8HST4KHz3Tve6xH2hV74Rbxn0sxg72FpBdsWddvKoT0vmB49MStNdSF+JgHf2/XIGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mE8c8f25;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3347F606A33A;
	Mon,  7 Dec 2026 02:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3347F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mE8c8f25
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=hh5MCKymAT5GqHqGoI0Gj1SOeeBW8hBLUnYgZw3lTe4=; 
	b=mE8c8f25GqLN60I6k6OpnBTJpKLGK0vn3C6GKMOBl5SPmqd6hmPEM/K1qymcHHYYWtbqAm2iHKD
	LXdNnLxJZK5QTzPyf7ysg5weyKj5cpqPRK7J7MCF5P1zZB3PV1KW3GYl6lzfbIF5me+WaJmsPihnQ
	0CrKjZ/rEL/57zOODzGCTwPJQ89ZAP168mup9DHUAEDtmLjWlFuxCFzVkm2eFNncJoUeDE7nVXHs+
	YAlPZXqTGDTEZMCI3ehy5okUTd+bAPOzt9ITQoYRmaxlNheuTVsxAPXW7W8J3//5Bg4WK3AnTltO5
	cHmlmhnsk8A6R9eUzCXmBdkCQDYCGa3Rvs+A==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOeP-000000067xy-3Qw7;
	Mon, 07 Dec 2026 10:40:26 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:40:25 +0800
Date: Mon, 7 Dec 2026 10:40:25 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: dh - fix missing DH public key validation on
 non-FIPS kernels
Message-ID: <axYcmckH3GCilaly@gondor.apana.org.au>
References: <20261125231954.1857828-1-rc4d5a@protonmail.com>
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
In-Reply-To: <20261125231954.1857828-1-rc4d5a@protonmail.com>

On Wed, Nov 25, 2026 at 11:20:13PM +0000, Ryan Prinz wrote:
> dh_is_pubkey_valid() returns 0 immediately when fips_enabled is
> false, so on a non-FIPS kernel dh_compute_value() never checks the
> peer's public value at all before using it to derive the shared
> secret.
> 
> That gating was added in the Fixes: commit because the function's
> own range check (2 <= y <= p - 2) used to take a shortcut: it tested
> y < p instead of y < p - 1, relying on the y^q mod p test further
> down to reject y == p - 1. That test only runs in FIPS mode, so the
> range check alone wasn't safe to run unconditionally, and gating the
> whole function was the simplest way to keep the two consistent.
> 
> drivers/nvme/common/auth.c requests "ffdheNNNN(dh)" for NVMe-oF's
> in-band DH-HMAC-CHAP authentication, used by both
> drivers/nvme/host/auth.c and drivers/nvme/target/auth.c. Forcing the
> derived session key Ks to a known value lets an attacker who holds a
> handshake transcript perform an offline brute-force attack against
> the pre-shared key, which is what the DH exchange is documented to
> protect against on top of plain CHAP. With bidirectional
> authentication enabled, an attacker can obtain a transcript by
> connecting to the target directly and requesting it without valid
> credentials, exposing the target's authentication key
> (dhchap_ctrl_secret).
> 
> Fixed by computing p - 2 directly and checking against that instead
> of the y < p shortcut, so the range check is a complete partial
> validation (SP800-56A section 5.6.2.3.2) on its own and can run
> before the FIPS gate rather than behind it. The y^q mod p check
> (SP800-56A section 5.6.2.3.1's additional step for safe-prime groups)
> is unchanged and stays FIPS-only.
> 
> Fixes: f66a211e8c5d ("crypto: dh - Make public key test FIPS-only")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
> ---
> Verified by building crypto/dh.o directly, confirming it compiles
> cleanly with no new warnings or errors.
> 
> Also verified step 1 itself under AddressSanitizer/UBSan outside the
> kernel, by building lib/crypto/mpi/'s arithmetic files standalone and
> running the new code against mpi_sub_ui()/mpi_cmp_ui()/mpi_cmp().
> Using p and b_public from crypto/testmgr.h's dh_tv_template[], y = 0,
> 1, 2, p-2, p-1, p, and p+1 all produced the expected accept/reject
> result.
> 
> AI Disclosure: An AI assistant was used to assist with the
> analysis and testing. I have verified the vulnerability, the fix, and
> the test results myself and take responsibility for this contribution,
> per Documentation/process/coding-assistants.rst.
> 
>  crypto/dh.c | 40 +++++++++++++++++++++++++---------------
>  1 file changed, 25 insertions(+), 15 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
