Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152076;
	b=xjwvS2Yy0nHe6WDEHGiFT2bOvrJh5xohdoyzoIefWDnRyNPHnDLa8Z8jDw/+sy+u5bk2
	 iE8r3z+1qJWMJzBYDvFoNz/A52H5liiKQnRHi4Gk8dJpTyNo5L3DazqtGz/uOVi0KlcRg
	 QCRGZSrMgnuief8idY05uMEHWpppjs3+egVQrYpSLQ+4z2gm0LiWrjGrB7HpqLt2uTL1E
	 7ZgcB9eor2CpFoDhe1naG5Pq725BNs/qz8BrYTgRHl62lC4TNjBzSWJaTJMtma0cOh26I
	 XtVPdVFNd44CCS8K7V2cLFW1HXkK8022HvoDm0ljVknyeICf/stBF1LFF2Ve+StIsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152076;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jTtqOjjR4m0Nb6JdMRgZZD1jaY6Fj9ecrQp8wQqqkl4=;
	b=l/wUnGhQ5iXePZxJqB8jP3NctqBBqjaceqGyN3c0wrOnzY1MFSPKwC5VNLBZWJZl5FFG
	 xjByveCrCdMEd9a/A9QJVZ4L4I8tclkhQNOrbko7/ssw/xbUz7qnRn2XavhphFQ0S23ge
	 9nObnMy29Hsn1ljsTfEfsjwkNNrUmvYp1+FFRl2tTBr9TXWra2ehE0AIJnsh1Zpe4/DOT
	 SnBYOL5Wxk8HPAFD64DFyPbTPaB+okhvWg/ofxxpseDv8KF1zUiZ60/la1ea6aMQtp4fL
	 bZ94UNT++D7oIM0Bv4093x3e5Qqkn/Y/MsSCzrLABui8VP08/20klSp6mBlaAUHUwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BQyYu1OQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UIpuBz2l;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E406606A31A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 19:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BQyYu1OQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UIpuBz2l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796152075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=jTtqOjjR4m0Nb6JdMRgZZD1jaY6Fj9ecrQp8wQqqkl4=;
	b=BQyYu1OQuMs/6oHQwKf2wnkJcy2SZh9XEGg1w7d8k0ov+qt9VfeNoYLC5tvMPKkwR9lCY4
	DHoW8W4aIo/bkewoAoXCoKHc1kM0QF2MFCLHc9bTnJvgTi41ruPN5aYa1IGanT0lweS5eM
	L5Dtc+1Q7KyajVeDKTe5Fp7aSTiqcwg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606--C4XW6rvOyy0G02KHgjERg-1; Tue, 1 Dec 2026 19:07:52 +0000
X-MC-Unique: -C4XW6rvOyy0G02KHgjERg-1
X-Mimecast-MFC-AGG-ID: -C4XW6rvOyy0G02KHgjERg_1796152071
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so31582635e9.2
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 11:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796152071; x=1796756871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTtqOjjR4m0Nb6JdMRgZZD1jaY6Fj9ecrQp8wQqqkl4=;
        b=UIpuBz2lnoDtbVHN7Zdk4jr9kDwlVKCDtBkfK4125FccRVIt1yFHxjGT7h1qwUU2Ky
         BRiR9bCdFDkxlJQ0wXlXd1W0r5O3KOuMTvg/t/oYoCD1LdHn3DLOZiMAVDmU5W9QlYso
         6uOMB25RzY/XNpM9/xJzPsBK1QKsI9GaP85EnuEnAlVW0yM0JscU3v7BeY32UVQmZ8Yw
         2OaaiB5fxs3Of0RAX7Q3/Wf/kPpLkqb/D4VGKjxxBNo0aTWd5jhSVzdOffPnMSPunw3Z
         wy5UWJks2sIgRUxCozpQ44VUm0t2GZ7Q7YFlwgqEBNF2P41bTV5lPnUk91Hu50JqJZSr
         8+Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152071; x=1796756871;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jTtqOjjR4m0Nb6JdMRgZZD1jaY6Fj9ecrQp8wQqqkl4=;
        b=gmJGyvXc5f8WKkQ7e7qe0K/IpdsgH+trnVFRX6MEUajiQShQUiIYMWyXuhawbvQXVe
         qnG+jA3+fJXmMDnolpD5HPMHjsLMpiEdRXgXrSF3nXfXAhg1TohVc4KjGTcq9oXJsLZC
         AjUormGdJqSz0SKukv7yTs2jfm/U8lo+FJFuqHfqdZZWO3aYZLw11co6uJIdInLm2fkw
         DnHzKOQl6WYPXxqaNGjqXKg8kbUhqZMIBDTcodxyM1jVHqgRgt3tD82GaCshSPCwYuWv
         M54ZPiqCusWtIv7J4IEtBPw5dRkbY6FYeFN45JJRGqijydhPRxwB2Q7PyF4E0Ab5bvzY
         OMMQ==
X-Forwarded-Encrypted: i=1; AL+hErG8UbO5wQ9SVLURM8uZsGLO3ui0zHJ+4ZtGoqVq1Ww+HheWXf0/cYBLY7ww5gWhdlxr1lQT/kPgMru+mk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d8D1AvSQpEZSyFz1UgO39gEyUeHkxokNS9osuRNukzyRCzkzI
	5EtRdRro6QcdQpDGt+JoZftjmnWJF3XI8jO3pAtULl0qPtUlR+B/drBhDcQSdJKdaLN4FDvEnbi
	zvezt7GZBocVJmnTgBL+67vJYQ2QLXAs1mXRoRgs9od3UR9Xe1GzWm7yEgiSCkyn1XggGSJGFQ6
	Js
X-Gm-Gg: AZFdTZdmZQNLJ7JnscvmaM0olAxKXWAo81+KdeQvZBKWosSFZ1W5yBA6rczRD3dBKz6
	nQT6KlX6hnAJoGNTSx2ocimJurHOEMzxAJkex+2kVgUF1gVRYxlXpFbJ87d9P4fb44awFQG9UVA
	NcDuu2XV4HNg8BFb62HLw+ji2C36hp5d9Q61S4zENxjcRrxHbtPwdZwZc+ayl8CV6GfOiyXfEnp
	qGEqYnpVyKrGn3ebyLtHJFEh/4HwXOD7radUEenfNx6m6AbDj7pGtNzEk7aai1+nPZlYNIEud7k
	4ZFOaqDf1smbp3xnM/E/dObaMzGsVz3m3zHJW8DODxF2FQEejmxzRJ7T81+xWovT8rgkybXi0Ve
	RIc2/uYcfnZkS1lSwXf/B9P30JiXZhyNxUO8s2fMCMGY=
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr783422875e9.6.1796152070837;
        Tue, 01 Dec 2026 11:07:50 -0800 (PST)
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr783422725e9.6.1796152070529;
        Tue, 01 Dec 2026 11:07:50 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1095700965e9.12.2026.12.01.11.07.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:07:49 -0800 (PST)
Message-ID: <a8043c84-ffd9-4c11-8dc3-e858044e2841@redhat.com>
Date: Tue, 1 Dec 2026 20:07:49 +0100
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
Subject: Re: [PATCH 1/4] crypto: Add a wrapper function for checking the HMAC
 key length in FIPS mode
To: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Biggers <ebiggers@kernel.org>
References: <20261201184722.887139-1-thuth@redhat.com>
 <20261201184722.887139-2-thuth@redhat.com> <sashiko-outbox-244002@kernel.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <sashiko-outbox-244002@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 01.12.26 um 19:52 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: hmac - use fips_hmac_keylen_disallowed() in
>    hmac_setkey()
> --
> 
> commit 4ffb5320ef4c37faa3b0412bbad1381631271b73
> Author: Thomas Huth <thuth@redhat.com>
> 
> crypto: Add a wrapper function for checking the HMAC key length in FIPS mode
> 
> This commit introduces a fips_hmac_keylen_disallowed() helper in
> include/linux/fips.h and converts hmac_setkey_ahash() in crypto/hmac.c
> to use it.
> 
>> diff --git a/crypto/hmac.c b/crypto/hmac.c
>> index 807e08b252c55..53ed48deb4b5a 100644
>> --- a/crypto/hmac.c
>> +++ b/crypto/hmac.c
>> @@ -246,7 +246,7 @@ static int hmac_setkey_ahash(struct crypto_ahash *parent,
>>   	u8 *ipad = &tctx->pads[0];
>>   	int err, i;
>>   
>> -	if (fips_enabled && (keylen < 112 / 8))
>> +	if (fips_hmac_keylen_disallowed(keylen))
>>   		return -EINVAL;
> 
> [Severity: Low]
> Should hmac_setkey() in this file also use fips_hmac_keylen_disallowed()?
> 
> crypto/hmac.c:hmac_setkey() {
>      ...
> 	if (fips_enabled && (keylen < 112 / 8))
> 		return -EINVAL;
>      ...
> }
Drat, I indeed missed the second location ... will fix it in v2.

  Thomas

