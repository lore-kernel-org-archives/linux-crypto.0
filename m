Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991157;
	b=FQ1DCINXWbWzGfjyx111+PpAfjM3RV4oy8lgOt7XMJg/94sv6Uw4jIliYjYT11Qfibui
	 pV/mbmzsemtEmAZbIH2fB1tB9z/Ggs0oSBkVyrRFA+rOjXCKO4vi1iXNKbzSobSfktZrl
	 CRKPWZO4xGzhslpjUWnX8uTMLGF7Bh8yUSRdmiH5Kq1YaAZQQzJ63KlkO4my6ySSixKkc
	 C9zTlXyMuVLWC61OzyVyyVFVEP973vnt/jHc8BDW6n4/iFrIcH6zF7o1V+UQ07bZxmIIr
	 FID4MVW9U7F9bLbGa8WjFlq23SADQHHffx6yr8nJ/wHILDSzMNd6S6QwFKNyXWuxsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991157;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=eMkKQZEBFbnjNVptE1Yz1/2yahNitKGcTCn7Ytq0Pns=;
	b=UUEKl8VQjVPa8DKURjOFRsAKJBXaSZUPGmOwId1KMF2Q23C1hjO+GeqUTSc/voda/OpZ
	 hy+dfO26hwhL4Je7FZvtneoLneh/f9gleCbNVdLhypIuTmiXBeT0NSncc1vL1ZCzmdFc6
	 3bAU3TWN+vh/4doPuHmZHP1Hhktk1lzDQzHo38w/ljESlocYfJtTfZRqbLcRgqUor6VyH
	 4bQIHI6o+7e99lLKjXA4vcrWvNvC7UL9WZd77kjf1Gf2dS0a9uGuT01jVJZNkZAXsKEHN
	 8Iw7upbm6nc12do9+hmD9TjLvuwoO578MpHhzwCAmvWiYU/Fw/ROp8LSHY1br24Z3Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=oGS60fZ3;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F62606A682;
	Fri, 11 Dec 2026 12:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F62606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=oGS60fZ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=eMkKQZEBFbnjNVptE1Yz1/2yahNitKGcTCn7Ytq0Pns=; b=oGS60fZ32ED+iaijlFT2pvOCav
	IfIrHmvAplBLeor6UYqOiSfAp8oO0IJm+Agujqa8E0Vsr/Dx2HxfOedTMiS96GybxRZcj4V3tQsqd
	LCg57pe9ytMgbgMgNTrE6oGTWJeKv1zi799aNnqGQwkpjKPG1+ueQUmiLBSDjGM6ufodpWiyL2gsG
	5Y1YVo7fpfHL385tS6y47WZzTu6kL5vjvNbAUzTwJkCkvBj56fTGmmsYRNO3mdXVtLxEHno5KLPP+
	NJmdUsOVyQgC5cOM+3mUlkMqsr4jp0jKKHXllYLBvK6n8w+AfxFpqzchtX0tw34tQQfteTF1wsDD4
	EFacEoDA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzUH-000000082cL-2Zht;
	Fri, 11 Dec 2026 20:12:34 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:12:33 +0800
Date: Fri, 11 Dec 2026 20:12:33 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-crypto@vger.kernel.org, davem@davemloft.net, jhsiao@amcc.com,
	rosenp@gmail.com, chunkeey@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH 1/8] crypto: amcc - fix scatter ring full check
Message-ID: <axvosU1PlaskJRbI@gondor.apana.org.au>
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
In-Reply-To: <20261127040423.1023233-2-rosenp@gmail.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi

Rosen Penev <rosenp@gmail.com> wrote:
> crypto4xx_get_n_sd() compares the scatter ring head with the gather
> ring tail (gdr_tail) instead of the scatter ring tail. When
> sdr_head > sdr_tail but sdr_head <= gdr_tail, neither branch of the
> full check runs, and the allocation is granted even if it wraps over
> scatter descriptors that are still in use.
> 
> On an APM82181 (Meraki MX60), a stress test that keeps many
> out-of-place requests in flight stalls the engine with this: the
> engine stops at a packet descriptor that has HOST_READY set, no further
> interrupts arrive, and every later request hangs. With the check fixed,
> the same test runs to completion.
> 
> Compare with sdr_tail.
> 
> Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
> drivers/crypto/amcc/crypto4xx_core.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
