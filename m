Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496228;
	b=5l2UqgFYZb/ymIgsTvr6bSAEum1dky3cNRvY7aUoXIROTe+7huBxWD0Waf29JMg4Jf8Z
	 T05eAHmm/NqACz8mpkOu+C1DZEQQuBRNzurWePIA0+Cfc+bvfZKs4wXy1Tn6CgyuGMldT
	 kKYzGMMITqf2C+I4cfiRwJj+QxN1iwASVJtPlci/zHfFxuJ0N67eY8snNc+vJSCDDpDca
	 wwvY1VkPg+hlZNdefu1Yi7Piri/zeV9I5upy9NCb7z+OW1SOEIEvQtsUdG62sSnxweet+
	 1GLlSdUqy7Ue1TlPUaWWonmO6DrlXb1c7VR66p/oaxPfozI27si6T+k/OhbOK65gvVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
	b=3ATioyV5mSWMRcjgDdE60TAiSmWUDFeig5/GqPK7Eck0wqucbtqaBNL/QTUPrF5HW7Ef
	 jwueqlYk35peBAi1qmI5HIF0r7bfRn8uN6aaVrGlNllZqK6Osq8E76chBfkANc1lfPbw3
	 UoFGYUxL+ILjdAFmQOsKQAOHvqp3U/yWb0ql5bw9hJ2ZLAFm/ffMTLYbNXBsm/zQDwKtV
	 /g2kcLzFyNT+MIWs+mIKkOvaJMg8kONay1kKSiGZsNqOudxDv5xZ4O7awVkyWl76GjybA
	 sXOTavY7NSwU9rVrNWK7JNrzYsE93Iyy1k4XyklV01IjcUO8LincaJ/wLigqbkPsHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpCDZUaV;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E18606A32E
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 08:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E18606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpCDZUaV
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso513309a12.1
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 00:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496227; x=1798101027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
        b=dpCDZUaVXuZlzQJf/57RzfdkrrM7X36xGucvXl1U//kd7EhhTnOhB65uQ/BWMxZErx
         xSxULa9ydba9ONYEj15D/UUYrtnAM6W5p24g0hFSeK793YI7Oda0OV75OCA1L/1Dih51
         JdU4K7NuoKjYjSIauZNZcBCVzfXJsVSSC8WCrAAjD7ocJm69B3Q2KENruWT2xZ3IUIn2
         jrU35dHFOyfXhEs8awv5oYj6FYc8y3Hag/MRWX+rorGggw1PBatFBxuMB4kh7DsuPW+P
         NIzm8AgZSTUFLP+e70j7KHSBhsDAlka2BGR/t+XQgYeFMaJJFlRGniZXtKt4ONZl/PVA
         CZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496227; x=1798101027;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
        b=izV/N74qWOxrliHez987T0I4LM/sjTdFsiZ6qsyt2Vga1z2MS+lDCAzOyWRaCXLXfx
         31ppqUuBsuVwrnhTFTQzmew6MroVbldTV0OpTcWU0QFHiboy+PhrJxl/lq6hdPnC/WrL
         PcB7xFeOXmveq37/lrK5QXWi3Rw06tS0Mst/XVcH32fSx5ScRMCTK0qFx843uMpRZ+MR
         o3F2tjTbKjRjOtyKWZLLAjlZVeZ2l7YJUZouO3sOC99DPwxLL+a9KWKL7ptaq8bAXybK
         52N/jnWSceutCInqapzZXSlN5Ebk1JTFjPj04R6mbAKmzkYPyNgYnm0+JEjcN8f6Cg+Z
         aozA==
X-Gm-Message-State: AB4q+uFdQtDMjO4i5ICLgYzDQcZrO4N55HF247l8GMDqBJ4XxW/BWPS1
	vgt/jYbrO+CEVPPGgUAig2phug/V9EB5HasJc68Yza6+JziTKIxcGcvO
X-Gm-Gg: AZFdTZfRFH6+qOX0xadMSpzzjQwGtcmzptvcpqrVNKtGq4z19RAHe7ISS6mZRGEZliQ
	eKGPlZZ60SAeEl688HGakbe9EiMHVHGP4M7jSHJsoCLGU60qLACfoibnzoMV+1XFAGV1ioXzsG+
	Fkhc6TPr4iwfgVuGpc4Jrz8+azOUoCMKZC3T2urYZAVnvCFFyY2V1qZWwusP38CHt0JPyAkn7SS
	1Tj434CbLvkPaPZnPerev5vSJU+ahSDQsGoEpfn3lTyqqWgL27Hu7V88C2THPAC5CDBpFVJLvvf
	PbbF+mWqFiCPPaTsBcMeme+B+U+Wjy5o5kJwJmCaaQa3CJbUFmnaGQG2Csui7C6RttF96DQ2Lmq
	kNBrQcth/ymsgGPP1lY2x2Bs9t9yqmZImPaHkGpbPLJQg44Rfml/P9wNIEBatqN/fIiZbpLqrbH
	Bk8xInr3+WTW26UW5PACXtJVs5t6FwXnDPani0VzkDg85DWsWBd+3E6yk+1EOO/XwlCV5AqB47N
	Bo3bC4EJEbLyxMLYgIYloS3c8ToYRT+KHBzVFL8gZAGButClCZHyNsMmtjE1bGLXFxZvZI4fjDM
	d/rL3Ufza5anlhR2kxr6KNfgERIwVvrldtubxA3etRegmAqvodtdx5LqYF2DftrRitqnIy3m6zA
	d8bl7OAHrcm03OVf8mJZOZ6nAJajrKJByY6gnulGnHyo=
X-Received: by 2002:a05:6a20:c914:b0:3de:71c4:a22b with SMTP id adf61e73a8af0-429e5fd5972mr981222637.1.1797496226714;
        Thu, 17 Dec 2026 00:30:26 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm3974407a12.6.2026.12.17.00.30.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:30:26 -0800 (PST)
Message-ID: <dcb33d4f-b541-46a6-887d-a12c0fd89ec2@gmail.com>
Date: Thu, 17 Dec 2026 15:30:21 +0700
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
Subject: Re: [PATCH 3/4] crypto: sun8i-ce - enable hmac(sha1) on H6/H616
To: sashiko-reviews@lists.linux.dev,
 Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-3-c8228105579b@gmail.com>
 <sashiko-outbox-272921@kernel.org>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <sashiko-outbox-272921@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2569 BE 18:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: sun8i-ce: uncleared HMAC key on DMA error in
>   sun8i_ce_hash_prepare()
> --
> 
> commit 462249e006569ecb47b915c67c434a9063694f60
> Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> 
> crypto: sun8i-ce - enable hmac(sha1) on H6/H616
> 
> This commit adds hardware-accelerated hmac(sha1) support for the Allwinner
> H6 and H616 Crypto Engine, passing the inner padded key in the first SG
> entry and the block-sized key via t_ctr.
> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
>> index e7f8cbbd6d867..af14445410880 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> 
> [ ... ]
> 
>> @@ -403,6 +438,34 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>>  	byte_count = areq->nbytes;
>>  	j = 0;
>>  
>> +	if (hmac) {
>> +		memcpy(rctx->ipad, tfmctx->ipad, bs);
>> +		memcpy(rctx->key, tfmctx->key, bs);
>> +
>> +		rctx->ipad_len = bs;
>> +		rctx->addr_ipad = dma_map_single(ce->dev, rctx->ipad, rctx->ipad_len,
>> +						DMA_TO_DEVICE);
>> +		cet->t_src[0].addr = desc_addr_val_le32(ce, rctx->addr_ipad);
>> +		cet->t_src[0].len = cpu_to_le32(rctx->ipad_len / 4);
>> +		if (dma_mapping_error(ce->dev, rctx->addr_ipad)) {
>> +			dev_err(ce->dev, "DMA error on ipad\n");
>> +			err = -EINVAL;
>> +			goto err_unmap_result;
>> +		}
>> +
>> +		byte_count += rctx->ipad_len;
>> +
>> +		rctx->key_len = bs;
>> +		rctx->addr_key = dma_map_single(ce->dev, rctx->key, rctx->key_len,
>> +						DMA_TO_DEVICE);
>> +		cet->t_ctr = desc_addr_val_le32(ce, rctx->addr_key);
>> +		if (dma_mapping_error(ce->dev, rctx->addr_key)) {
>> +			dev_err(ce->dev, "DMA error on key\n");
>> +			err = -EINVAL;
>> +			goto err_unmap_ipad;
>> +		}
>> +	}
> 
> [ ... ]
> 
>> +err_unmap_key:
>> +	if (hmac) {
>> +		dma_unmap_single(ce->dev, rctx->addr_key, rctx->key_len,
>> +			DMA_TO_DEVICE);
>> +		memzero_explicit(rctx->key, rctx->key_len);
>> +	}
>> +
>> +err_unmap_ipad:
>> +	if (hmac) {
>> +		dma_unmap_single(ce->dev, rctx->addr_ipad, rctx->ipad_len,
>> +			DMA_TO_DEVICE);
>> +		memzero_explicit(rctx->ipad, rctx->ipad_len);
>> +	}
>> +
>>  err_unmap_result:
> 
> [Severity: Low]
> Can rctx->ipad or rctx->key be left uncleared on a DMA mapping error?
> 
> Both buffers are copied from tfmctx before either is mapped.  If
> dma_map_single() fails for rctx->ipad, the jump to err_unmap_result
> skips memzero_explicit() on both buffers; if it fails for rctx->key,
> err_unmap_ipad leaves rctx->key uncleared.
> 
> Since sun8i_ce_hash_run() returns immediately on prepare errors and
> ahash_request_free() frees the request with kfree(), the key material
> remains in the freed buffer.  Moving the memzero_explicit() calls to
> err_unmap_result would cover both error paths.
> 
I think moving the memzero_explicit() calls to err_unmap_result make sense.
It still needs to check hmac flag.
