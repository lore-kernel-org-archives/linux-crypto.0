Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611579;
	b=YBsA4ZCWCaUuUH4Iei0ctdqmlwIwqdHUYOel1GPSgq68vrd9l69SdM59+vPCveF+Mg/J
	 o3+avo9IFEfQrWOUsAyxOXX+Q58FkilXA3ttYxacYMSrgxwCmb3ojBNQ5FsTSRqXvT6ji
	 h1rdHCFOgbBO0+8FOCcT8nWSsyVaM3JGuU4MP2pYgo2MyvwQMSY0C7XuqJify1WP/oZ3m
	 LTvCL+NFol4AiBWFECr2n0ygi6mspe1z2S+ndCCbNXiMllPgXxFuH0TSMjsf+IsnZ/TN7
	 6Gf9XBchbFV8z+FZC1WZIEpH37cUgtVnSu+gAgAvYmGlW89XdAl7M6rNzYCuirAv11w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611579;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=22h8CVgm3wD/73+TYw5eqio3PponLuKMoeYdiS9TA4A=;
	b=W8wcimLjEDVNaHwKK/Is5b7Z1YmlGaCKTdDPseg9cYGU5bQR37QRtfPpJTVJUNpIQLDz
	 /fcdYJ9v7HoeQgpv0+u2Rni4G8UA4Gp8gs1HJMGlJtyBjTi/yz206NvSBPYO0OWOW7BZ3
	 0Ti9KCte1imdwPyHiYcwH+XEeDFL6PEs0dGk4YVhB3nhw++7xMuYrDASRrxYZZiZWrDaA
	 6VkapAIun8DWBKkpSq/8V3ZvlIf+7UDLRjH9zzpQX3s9Zl4lgCPZ5GxrkFJJQowEeu2Vh
	 03RWRXVMYdrrPdYzqyXrJ2nzDYxfqAW+WukSSKp64XoGs9+k/3cDDCkR26dRNRplHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=S9QLz6j5;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77609606A31F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 02:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77609606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=S9QLz6j5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=22h8CVgm3wD/73+TYw5eqio3PponLuKMoeYdiS9TA4A=; 
	b=S9QLz6j5d4omibqqhveNE3Pyrd9RvlA03X4qT6MyCdtkH+D3kVmJ+syFtICXhQVzzKMzRaO5XxQ
	pKp/G8oWxEfB35P8i3I0lVNNxu+KFConmQZsf3Wd9EJly2LxDIT/D557AcHdXCiacdekdOByrL81w
	qdk0AIoci4IGsHMoRA30nVXKXhEMK9lOLcNzHgYeYAdoHPVgHUU8wC4OTZIVLhX0x77YCu6SbHJDo
	1tpNxpPXxRsutAq+mxKRVSdHM39zzWZQVKc66H59dwz2AX+KYXI9rwNlhAVFtJGLdYfHE2IKdeYRX
	UhI1Gx5ww8SA2/Jof6L1PuWMc7HJDA1C+y8g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOk2-0000000685s-0J4s;
	Mon, 07 Dec 2026 10:46:15 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:46:14 +0800
Date: Mon, 7 Dec 2026 10:46:14 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Olivia Mackall <olivia@selenic.com>,
	Sunil Goutham <sgoutham@marvell.com>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH] hwrng: cavium - Unregister the hwrng before unmapping
 the PF registers
Message-ID: <axYd9jE6-WvtZprh@gondor.apana.org.au>
References: <20261129-s2p-d89-v1-1-256a5d97ba5c@mbzuai.ac.ae>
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
In-Reply-To: <20261129-s2p-d89-v1-1-256a5d97ba5c@mbzuai.ac.ae>

On Sun, Nov 29, 2026 at 11:30:49AM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> cavium_rng_remove_vf() unmaps the PF register window, but the hwrng was
> registered with devm_hwrng_register() and stays registered until devres
> runs after remove() returns. A read from the hwrng kthread or from
> /dev/hwrng in that window calls check_rng_health(), which does readq()
> on the unmapped pf_regbase.
> 
> Unregister the hwrng in remove() before the PF registers are unmapped.
> 
> Fixes: 680efb33546b ("hwrng: cavium - Check health status while reading random data")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
>  drivers/char/hw_random/cavium-rng-vf.c | 2 ++
>  1 file changed, 2 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
