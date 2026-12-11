Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992181;
	b=k2CyruZDQeodBjneCbWeqBiL2LCcS7xUx7mdiZGE+ddg6C+T+JxnR/A8wmfBuwk6b/jx
	 Ohqmkq5TxQJWUtjuXPK3kjBkVmVFwffbFS7EOOLbHbVgAN9iWAL9kGGlk9DgIH3Kzi7h1
	 QRHmHuXUqOMtRWaAkHC6q6y90PQCFZ6pkpSwKTGZlGKQZgdKGa1SED93+gBG42hrkqzsd
	 EFPf1GTNfvpD38QkbjgrdKxtcL6vP2m66x1/WuRuCsRMb6NhzZL9CFhE/5YWNBdhzcKuN
	 +ugseE+zR5Q20ZAZKOa7Pv475kzthpElL2bgO574kg/G9MC8/o3O7vsJisZz929n5dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992181;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FniImz6pMLPRlT6RjWW87PoWLLIl2Qj/iNOFRiuiYLY=;
	b=nHD3pP0IkecUkbGQPrxFcwCEIPfaFRv9O3wLw5iw+L2b9ezCZ76ggvtXARte/nfZwA/l
	 55xPkvxI/ddMev17krAFGj80T8zc389sJDNfUYfuZbW4649zVP2izIDUJX3f4NES8x94C
	 pxAdfGRLGMVphzkdMwnNvviov9rr87rWFRkJv3HG8bZNoMicV8c/5gGGfDCKn2N52Sats
	 65x+sxRTYtcl3kwNZLA5fScUTj4uTnz8l1z9sgACr3Jy6EEOSCgfPd868Zjk047K6G0Pi
	 ElQWSy0PIfvnIrMtfA47t0yVv+dIalUKxvE3JWOOjWsoH0c1cLgS0Y885MEMrQtMuYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mHFPjn2W;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270FB606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mHFPjn2W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=FniImz6pMLPRlT6RjWW87PoWLLIl2Qj/iNOFRiuiYLY=; 
	b=mHFPjn2WpbqSsD2q6irR9QHiDpBqS15jI5AtJ9z257NzihjPPqrFhhF8YXwtkuk8Qq+m0hqe5Fk
	/OAyUu4vNLtrOa/KeIJ8EaOCAUcp4wWeEDObQWJB8bE1By72KKRxVoKpiErmBPMtd/M6HtnD5CLVT
	a2S7pfDhT6E0YI9Kts5TH7oh3jgDK/oMvyMf+7kDXv9l+/5EeyyGmkACbk0rhLLphFLlf3yRQZnSN
	wurnzrbuz6Gj5YhmfXlM6lwNSNKaOerhXHhkD9LKLdkGa5+k1p2ZCH62WB0dvS0aOzmUlTazyznnw
	AgdyYj8qL48LFsvfpodFluLvbLp0gJLRUNsA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzkn-0000000837o-2yyp;
	Fri, 11 Dec 2026 20:29:38 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:29:37 +0800
Date: Fri, 11 Dec 2026 20:29:37 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: rani.hod@gmail.com
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2] crypto: tcrypt - restore request length in
 multi-update ahash speed tests
Message-ID: <axvsseck1WwTYEz4@gondor.apana.org.au>
References: <20261205-tcrypt-ahash-nbytes-v2-1-b988b85e2085@gmail.com>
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
In-Reply-To: <20261205-tcrypt-ahash-nbytes-v2-1-b988b85e2085@gmail.com>

On Sat, Dec 05, 2026 at 05:32:54PM +0200, Rani Hod via B4 Relay wrote:
> From: Rani Hod <rani.hod@gmail.com>
> 
> Since commit 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in
> API"), crypto_ahash_final() is an inline wrapper that sets req->nbytes
> to zero and calls crypto_ahash_finup().
> 
> test_ahash_speed_common() sets the request length once with
> ahash_request_set_crypt(), and test_ahash_jiffies() and
> test_ahash_cycles() then run several init/update/final rounds on that
> request. The final() at the end of the first round clears req->nbytes,
> so every update() in later rounds hashes zero bytes. The results are
> still reported as if blen bytes had been hashed in each round, which
> inflates the multi-update figures (plen < blen) by up to two orders of
> magnitude. The single-update cases (plen == blen) go through
> crypto_ahash_digest() and are not affected.
> 
> For example, sha256-lib under QEMU (x86_64, TCG), "tcrypt.mode=404
> tcrypt.sec=1", in bytes/sec:
> 
>   test  block  per update      before       after
>     15   4096        1024  1652248576    46739456
>     16   4096        4096    49266688    52375552
>     20   8192        4096  3241795584    52166656
>     21   8192        8192    45522944    54394880
> 
> Tests 16 and 21 are single-update cases and serve as a baseline.
> 
> The cycles mode (tcrypt.sec=0) shows the same: test 15 went from
> 1 cycle/byte to 92 cycles/byte, against 106 cycles/byte for test 16.
> 
> Restore the request length at the start of every round. In
> test_ahash_cycles() this is done before get_cycles(), so it is not
> counted in the measurement.
> 
> The problem was found while testing an out-of-tree hash driver. A
> counter in the driver showed that a whole tcrypt run issued only as
> many update requests to the hardware as the first round needs. The
> analysis, the fix and this changelog were prepared with the help of an
> AI coding assistant (Claude Opus 5.5) and reviewed by the submitter.
> 
> Fixes: 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API")
> Signed-off-by: Rani Hod <rani.hod@gmail.com>
> ---
> Testing: x86_64 defconfig with CONFIG_CRYPTO_BENCHMARK=y, booted under
> QEMU (TCG), "tcrypt.mode=404" with sec=1 and sec=0, with and without
> this patch (the numbers above). crypto/tcrypt.o builds without warnings
> with W=1.
> 
> A backport to v6.18.64 was also run on a Banana Pi BPI-RV2 (Siflower
> SF21H8898, riscv64) with an out-of-tree driver for the SoC's hash
> engine, "mode=400 alg=siflower-ce-sha1 sec=1". For each block size, the
> multi-update tests now report lower throughput than the single-update
> test, as expected, since they hash the same data in more calls; before
> this patch they reported higher throughput. The driver's count of update
> requests sent to the hardware (418263) matches exactly the number
> expected from the reported opers/sec of each test.
> 
> Not tested with any in-tree hardware ahash driver.
> 
> The bug only affects benchmark output, so I have not added a Cc to
> stable; v6.16 and later are affected if you want it backported.
> ---
> Changes in v2:
> - Drop the Co-authored-by: tag; the AI assistance is disclosed in the
>   changelog.
> - Link to v1: https://lore.kernel.org/r/20261205-tcrypt-ahash-nbytes-v1-1-6ab5355c2ba0@gmail.com
> ---
>  crypto/tcrypt.c | 5 +++++
>  1 file changed, 5 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
