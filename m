Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498776;
	b=XR5w6wp20Gt5+dp4k6c70mu8dXmXP16jOpWF+UC5iPHuA3qx21FVMdgmTISlBcjH3rjj
	 iCf46r3nOkelGRqRmywFB2EHOzgdt3QemC6BLKHVZ9LGyyX21SB3E42N+DcO1+UGI6ZDa
	 zsXXJjft77KEzzKlKYoiYxqiL4z9fdn2C6JD4DTsMShi5wXLGRSdXmAZWOUGrE7dKvGUn
	 WGHiG5LFLR0srFvLVZdptBhsb+uReBmg0FP5+e6po+c35HFMPBq7K/jYUc2ZShgy65+xz
	 T3qzN3s4nLHYgyXEbjW8GYAsdTqZTeirHMOfWRFCnywJHh/CP3LrmNU7Sq84w6vw24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
	b=F0AQ3zGTza/lbLtGoZhn1iuEWdIMBUYVnTtA/dlwpJEoLQhLnUYYWC848MFQD2Mbbp0E
	 9VUvncl9QyeK+Wey8sMMcrosAZmlX0Gnt6bODZEva1Rohb5OplWWA8fHwf8Nod8tu0ylE
	 HdY8Du7EE5E/g/Ko/SJ0dhQgDCQONEIbYuw5LzyhSk+PTNoeAECCF1RwVZMLNgXESwNGg
	 6DuqFwxcAwG6+M/evj8aEbBnQp42nJ6yHHNeQdoAOq9KgKmrybyS4P+piaJY+lgyrC7qV
	 1sR+AnKLRQCwfFvMOtiGJrPoINru2MACFkK0DDoZ4ZufQNuChDwVZUpzxd6ENW4awtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHY+8kNy;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A359606A32C
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 09:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A359606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHY+8kNy
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so253037a91.0
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 01:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498775; x=1798103575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
        b=RHY+8kNyaA0i+Dcip/bnQtF9dMYipOw2Ui4LdZs7LSPp4xfMDJQslgkjT9xBoVixmt
         SdkntU33jJuQcOhMPeXRv3Rzv40R4ysqyI8rauDf0b0cC1ur37UEgpY06+YQgfqpo218
         hVbcayUtvbLEEt/enehoAHM6YegmzKTXDQT9TcqF1mqucwMu1KE+51qEVtWJ+qPU62pl
         Rb5T75Oy2OC98qqxUi+bWpeNSE/pyEhF8TKzW/Ut/ycyAV//qErCD9OHkVye/Qy64M8l
         boePvi4xnVF+Tf1ytM27IirnxTfkS/UZs+5AcjtAjxWKs4IGyPtrecPLRuimu9FyQy0P
         xKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498775; x=1798103575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
        b=enVwKrsTPx2GrKFOYbTOcWJgwUJh6jdCmgSHhWsfJ3OmdDpjq5Nr211gdqgruQ2yf8
         14LhbAVCkAk16yVgjJQVSasKPGggD2haQi62aOIoIJyvtiLDlG2unCdTMXjv/D1uxlNE
         2/EcXG43A8CvUyTYDVcMco3gqIoTyD1Z2hlkO6z/m6hBoZgvosdcJ9+wGv4o7z4Z2Irf
         nC9p8wPaPCAR0qGiI84rY2AZYwL/FMNs38fXjwdYJS00kCF592HESkXB+j2WpEdpBH6d
         wGKNGYzsfl/rC9RMeVNwR54k/e3b1z3ZiVGaLk6AZxYfmpPfzc7fh/hhayV1lxCfGvXK
         vTUw==
X-Gm-Message-State: AB4q+uE0TDUZ3yGfe+oCjSg2RiMxa8+dUVr/sGONcBNrMvcmEkg4ApX9
	i3TkybUoXEeoA9L9Vx9wqeoWGCIKiG15ruquOKH9TQUEoJybTi0OBLnw
X-Gm-Gg: AZFdTZd7exZgBBqLU5pS9zkzMO/2jYQt38Pwkte0MhfzEviFMn2NVrMY/3dy5p0+pNv
	LmFi3ziH7Ia2E2pQ0Ioy+G8u4YVzUOmJaXB1Qao5Ur02TyUnR5XLx3usxVLl722Gba1Vlcm0IhA
	+hIzfJ7QWAxzSvah5Hu8wOiG41Ie4uyjct/qjWtBzoC4Ce2zXvvXn4mCFhmyKMqw1jA76lhK4TS
	IzGBPPkYSS/aiSl6c7UfGo0GYZqAczX3pSaUxt1fyELcjqCdfLkCCb0GNSkdgUXf7WC9IeB2ZWp
	kVgCE51QXktLPXyyKnHtVCmNAng4wocgMSfnHzb97btYmoXAnyaakXT7UsMnMt83MsE1ovn+XSy
	4V2hrtRefGPN0w1G3S1TxyAGU/OhuXwc/zzRkUTaehqNRWxVvcXIJDYx/tJwOfU+y2xlN46UgE8
	OX222wyq6B6UN+0wmdFQsF04+zUHyjmKx6C8sTEViG1xm9Y9/qW50T2jq4BeT/K+SuT/9TS7eNR
	ZtkJvQZatXoRSkxUO+50Tiu735SYGdLh8Esw+BuL5MY7qvgn1MMVrL0Xq2NzcsPHgNHJn8YqCdB
	3W4+C1tTMNWgPi2F2ds6vogaAvBXIkM16D0S/tPXLlIWowtjlFJjrh0Fqzn2M0KvHwn+Vy89W1D
	iR1n9BKbjzKmH2nWrRE90WTl9W1ZL71nXZrVwRtFMwq0=
X-Received: by 2002:a17:90a:e7cc:b0:3b3:cb3b:1965 with SMTP id 98e67ed59e1d1-3b9701f85fbmr861994a91.16.1797498775343;
        Thu, 17 Dec 2026 01:12:55 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm15203840a91.4.2026.12.17.01.12.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:12:54 -0800 (PST)
Message-ID: <5bca3fb8-d1da-44d5-a895-fa9fc2660cc9@gmail.com>
Date: Thu, 17 Dec 2026 16:12:50 +0700
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
To: sashiko-reviews@lists.linux.dev,
 Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-4-c8228105579b@gmail.com>
 <sashiko-outbox-272922@kernel.org>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <sashiko-outbox-272922@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2569 BE 18:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] crypto: sun8i-ce: hmac(sha256) priority 300 shadows SIMD
>   hmac-sha256-lib
> - [Low] crypto: sun8i-ce: commit message compares HMAC-SHA256 to itself
> - [Low] crypto: sun8i-ce: missing HMAC_SHA256 case in
>   sun8i_ce_hash_prepare()
> - [Low] crypto: sun8i-ce: unzeroed HMAC key on DMA error in
>   sun8i_ce_hash_prepare()
> --
> 
> commit 463861702cec7e7fd1e0b851062a952ff53f44f6
> Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> 
> crypto: sun8i-ce - enable hmac(sha256) on H6/H616
> 
> This commit enables hardware-accelerated hmac(sha256) support for the
> Allwinner H6 and H616 Crypto Engine variants.
> 
>> The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
>> HMAC-SHA256.
> 
> [Severity: Low]
> This sentence compares HMAC-SHA256 to itself; should the second
> occurrence be HMAC-SHA1?

> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
>> index 41d58982e03f2..380a6a2deb344 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> 
> [ ... ]
> 
>> @@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
>>  		.do_one_request = sun8i_ce_hash_run,
>>  	},
>>  },
>> +{	.type = CRYPTO_ALG_TYPE_AHASH,
>> +	.ce_algo_id = CE_ID_HASH_HMAC_SHA256,
>> +	.alg.hash.base = {
>> +		.init = sun8i_ce_hash_init,
>> +		.update = sun8i_ce_hash_update,
>> +		.final = sun8i_ce_hash_final,
>> +		.finup = sun8i_ce_hash_finup,
>> +		.digest = sun8i_ce_hash_digest,
>> +		.export = sun8i_ce_hash_export,
>> +		.import = sun8i_ce_hash_import,
>> +		.init_tfm = sun8i_ce_hash_init_tfm,
>> +		.exit_tfm = sun8i_ce_hash_exit_tfm,
>> +		.setkey = sun8i_ce_hmac_setkey,
>> +		.halg = {
>> +			.digestsize = SHA256_DIGEST_SIZE,
>> +			.statesize = sizeof(struct sha256_state),
>> +			.base = {
>> +				.cra_name = "hmac(sha256)",
>> +				.cra_driver_name = "hmac-sha256-sun8i-ce",
>> +				.cra_priority = 300,
> 
> [Severity: Medium]
> Does setting cra_priority to 300 shadow the arch-accelerated
> hmac-sha256-lib implementation from crypto/sha256.c?
> 
> Because CONFIG_CRYPTO_DEV_SUN8I_CE_HASH selects CRYPTO_SHA256,
> hmac-sha256-lib (also priority 300) registers first.
> __crypto_register_alg() prepends newer entries and __crypto_alg_lookup()
> requires a strictly higher priority, so hmac-sha256-sun8i-ce wins the tie.
> 

Yes, /proc/crypto reports that both hmac-sha256-lib and hmac-sha256-sun8i-ce 
have the same priority (300), and since hmac-sha256-sun8i-ce register later
it would shadow hmac-sha256-lib for ahash callers. I tested it by running
tcrypt (mode=400 alg="hmac(sha256)" klen=64). The result showed that sun8i-ce 
was selected.

Given that benchmark results showing hmac-sha256-sun8i-ce is slower than
hmac-sha256-lib, I plan to drop this.

Just curious, do the algorithm already supports by sun8i-ce (such as md5, sha1, 
sha256, etc) face the same priority shadowing issue against the *-lib 
implementations? If so, would it make sense to look to adjust its cra_priority 
in a separate patch?
> On H6/H616 this demotes ahash hmac(sha256) callers such as IPsec from
> inline ARM64 SIMD.  Incremental callers fall back to hmac-sha256-lib
> while paying a full memset() per init and holding CE runtime PM active,
> and digest() calls incur kthread wakeup, ce->mlock, DMA mapping, and IRQ.
> 
> [ ... ]
> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
>> index c438cdb6af71b..b8311f24744bc 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> 
> [ ... ]
> 
>> @@ -76,7 +77,8 @@
>>  #define CE_ID_HASH_SHA384	4
>>  #define CE_ID_HASH_SHA512	5
>>  #define CE_ID_HASH_HMAC_SHA1	6
>> -#define CE_ID_HASH_MAX		7
>> +#define CE_ID_HASH_HMAC_SHA256	7
>> +#define CE_ID_HASH_MAX		8
> 
> [Severity: Low]
> Should CE_ID_HASH_HMAC_SHA256 also be handled in the software-padding
> switch in sun8i_ce_hash_prepare()?
> 
> drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c:sun8i_ce_hash_prepare() {
> 	...
> 		case CE_ID_HASH_SHA256:
> 		case CE_ID_HASH_HMAC_SHA1:
> 			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> 			break;
> 	...
> }
> 
> Current H6 and H616 variants set hash_hardware_padding, so this path is
> not hit today, but sun8i_ce_register_algs() only rejects software-padded
> HMAC on ESR_H6.  Any other variant without hardware padding enabling
> CE_ALG_HMAC_SHA256 would leave j at 0 and fail every request with -EINVAL.
> 
> [ ... ]
> 
>> @@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
>>  {
>>  	switch (ce_algo_id) {
>>  	case CE_ID_HASH_HMAC_SHA1:
>> +	case CE_ID_HASH_HMAC_SHA256:
>>  		return true;
>>  	default:
>>  		return false;
> 
> [Severity: Low]
> Can sun8i_ce_hash_prepare() leave HMAC key material unzeroed in rctx on
> DMA mapping failure?
> 
> When sun8i_ce_hash_is_hmac() is true, sun8i_ce_hash_prepare() copies
> tfmctx->ipad and tfmctx->key into rctx before dma_map_single().  If
> mapping ipad fails it jumps to err_unmap_result, skipping memzero_explicit()
> on both; if mapping key fails it jumps to err_unmap_ipad, skipping key.
>

I think it is the same as https://sashiko.dev/#/patchset/20261216-hmac-v1-0-c8228105579b@gmail.com?part=3.

> Callers such as algif_hash free the request via sock_kfree_s() without
> zeroing it, leaving up to 64 bytes of copied key material in freed slab
> memory.  Zeroing rctx->key and rctx->ipad unconditionally on the error
> path would close this gap.
> 

