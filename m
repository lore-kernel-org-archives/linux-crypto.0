Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799291;
	b=qQqp+6KNRVA67k7UamtygEkSU+sevJGTVT95AxXNGid3r/bKAkxDRA9rxFO9mukpBD3k
	 eB8p0u62g6xCPj0gRKei0J8xf4l5z4pc6DbT0ZqT1eSV8bKEmWQjLo0pDwA6RYrLM5RJg
	 YokOhWeipyPwzEckU8TFgtIJolv5zByxRMQlNZot9rUFIdbLXCSeLx9pEXCTZ6xkKrJ/U
	 +q8ucyzgiS1PLWClO1ZpeVq5eOGmGNUJEpxPkXAJMAUfHbR8pGmgeVNX25Sm2Tdnfn/+R
	 indFfiZAzhhHaSkcbUVC4wBkqVGoPm6PJkOaBagmMemUcoaoUmZJPBqa0TZicuWGW+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799291;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/36DKAdS/2QFuzxDVTAQkQf8pms6EWCFmIHwZGffnTw=;
	b=IqsHzZBX3A27hypf9iMnREr75+in5KBxi9DNPAbMK07J2jaCgtdrVH+A1FEHH6vZLhJ3
	 p2/dK+KwnSTU/rinkPvaTUO3hFBN8AZ4AeP1y8drVYVzCz70kr9t223DJeUmpvUCnKzSJ
	 rs9+uCT6+O+2xWEcUFe8AOqEdJ+1QcQcSbR5gBUy3yQ5p1r0KW7UjIdA5pr/SjA818VBA
	 UakTPzHdCa+BXt+mOo96kaOeo+a18afjJYOr69NegzJ8ZYntVjkLja2fMtS/sxIt+y79o
	 EPBVanPK4FaFABWZFJ7mhq2h1KHoKzzHD+6U27owEsxs58SDmuQEfAVUQnZzEdRGYjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P4cnK0vp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gXLDNAMo;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F28606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P4cnK0vp;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gXLDNAMo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796799290;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=/36DKAdS/2QFuzxDVTAQkQf8pms6EWCFmIHwZGffnTw=;
	b=P4cnK0vpSV60RQYFRFoUBtt6BtSBkYxBtuzOQvGw3uNkira5qgYUTDMcGKCFPlzYc89Tf3
	SXeD+YugxqYE4FCfIkap3aBKvgaoi0Fv+jHdAFy3azKZdA+YUetvQwIZiWsptfE2Y8qkmC
	PqyUkp0zXnSHpFW8STsvxmm9n6YZidQ=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-hvPOoqsyNJSJxTDB2TIa0w-1; Wed, 9 Dec 2026 06:54:48 +0000
X-MC-Unique: hvPOoqsyNJSJxTDB2TIa0w-1
X-Mimecast-MFC-AGG-ID: hvPOoqsyNJSJxTDB2TIa0w_1796799287
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so275060f8f.3
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 22:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796799287; x=1797404087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/36DKAdS/2QFuzxDVTAQkQf8pms6EWCFmIHwZGffnTw=;
        b=gXLDNAMo0/7iTvJbsN9FfSkpH41iPV+T4R3FvWFSdqLqnNMIgG/qUPvC5Dj8e329VO
         UUQ5uEZdOlzw3VuIaVPTfBlRVz+zuI1OJVd9wdfuHbjbh1hlQk3JAo8gG8k528ET7cXW
         ktUH7KQXc6t4ZT4wU9qS6jtJ0HhjAeVX7ipRqGcl3q/lvEYQxiK1El3/XUmjJ1Oa486E
         Zb5A6BkD/47gPcYYmpoCW105ugJfNeSjxiCpRDgZliqZZI0MKRqHlhtjfwIOorBnHTL3
         +0R7TOLm7WOXQDPZHz9QEJcWtWTXD3HgLRemZ9ty67Vymg41ZRqLxY41ksgXV5Ww/JzO
         AqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799287; x=1797404087;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/36DKAdS/2QFuzxDVTAQkQf8pms6EWCFmIHwZGffnTw=;
        b=VDN7XuUpl1nnZCGOLj+dFPNPdQQfDKNj6T3p8qLyEhb5nYEcfEcG+Akd9Fa7yOCZgU
         5/937jdAsjo80bFC7yQO7ccobtR2ZmFOghOojhO03qWc/bYxOvURZJdiifvYOQX0Llix
         pStV6hUa7jglM2kUNuNqFR8dAmDVSS4oCJRaSvd9HvSkL7pMt4aA4zVsW2XSvPHToXov
         q0Cw1+TW6p4N6DAeclptPQtrbaokfkwGGShWW/RDPaWX6lXXqoyKTCgI1C41mAJ2VYVl
         a7ZiVdVaEPYPR+V9TH0cZsxrEvsapFvHTbRQGEHX5kA/I37V/XIYXBnLaLa3DpliZQpB
         5hOg==
X-Forwarded-Encrypted: i=1; AL+hErEqBA8jVXCWY3vsUMwSZvtj8ogqq11Ob4YSPKKPfKJcwJnWizgks0LYlOvDBFOrbVS+Ceyp7+48cpVyiWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiPbq2QW5/csBtQ7gOxNUI2BEFVwdzQtXdL+rqZ6foCZ4xPw/E
	ewpG/Ji7tES70E1TMdv76h7JJRrlRQchAom+nbfjv/IFkWnRuXMaLreHgUvVGjaqBhEY30LjyJA
	t+uqciRqtcAl5WRNiF6XXX8fvyJdm0+57I/0D16S+ajHVKnHRjSNqcsaG2syVSeh05jUYu4p0Ib
	SB
X-Gm-Gg: AZFdTZf2dh6cNovBIzVjVQX/ojJVOMRN/a0YrTtE/aiafdkRHaKtZoIozudxCAqLpZG
	jegzt0h3xBVdfpgkpxZxWXSgWXh4QEi3xrAV1kAISTY0pIecn7RCZI6tou4QttLlLjtAcWUnQ9t
	v76pt7BJI1ZdewCHExR4vVijfTsIjG2cOI++P2tJYLSc4i0LcIbgX3lUGLDcLZ2Wx+GLlQUMidY
	pRo/4fPUam34znMX/CtHwIt5DRYHBvM/TdnwB07N6qTeSliyj3HBOsLjcqxoeztS/bUNKM6vr1O
	z9rk3JUs99SI9IsBJhCCK6NdfdGadXs9GTXdT2DiXVcbWuiOGjGlZMX6ChyUW0NUWyZqg5Gx7kA
	PPx/zCCvBfuOMYwBEwNjnuH1RWZLbW9QLj250Ff55iKw7
X-Received: by 2002:a05:6000:2b8e:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4e03fba2dc5mr1967020f8f.4.1796799286905;
        Tue, 08 Dec 2026 22:54:46 -0800 (PST)
X-Received: by 2002:a05:6000:2b8e:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4e03fba2dc5mr1967001f8f.4.1796799286553;
        Tue, 08 Dec 2026 22:54:46 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.217])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm4304803f8f.7.2026.12.08.22.54.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:54:46 -0800 (PST)
Message-ID: <c3ca5d41-d25f-4a61-903c-7060ceaf6a79@redhat.com>
Date: Wed, 9 Dec 2026 07:54:45 +0100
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
Subject: Re: [PATCH v2 2/4] crypto: fips - Add back the lost key length check
 to the hmac(sha1) algorithm
To: Eric Biggers <ebiggers@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Herbert Xu
 <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>
References: <20261203093316.97847-1-thuth@redhat.com>
 <20261203093316.97847-3-thuth@redhat.com> <sashiko-outbox-247502@kernel.org>
 <bee89fd0-c158-4c5f-ae2d-6c32fa2b51f8@redhat.com>
 <20261208182708.GA2884396@google.com>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261208182708.GA2884396@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 08.12.26 um 19:27 schrieb Eric Biggers:
> On Tue, Dec 08, 2026 at 10:51:13AM +0100, Thomas Huth wrote:
>> Am 03.12.26 um 10:50 schrieb sashiko-bot@kernel.org:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Medium] crypto: per-driver FIPS check in crypto_hmac_sha1_setkey()
>>>     skips HW drivers
>>> --
>>>
>>> commit d6b7b3a077cba610436db798132876d0dbc2035d
>>> Author: Thomas Huth <thuth@redhat.com>
>>>
>>> crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
>>>
>>> This commit adds a FIPS minimum key length check to
>>> crypto_hmac_sha1_setkey() so hmac-sha1-lib rejects keys shorter than
>>> 112 bits in FIPS mode.
>>>
>>>> diff --git a/crypto/sha1.c b/crypto/sha1.c
>>>> index 4fbf61cf03709..83eb405f011f0 100644
>>>> --- a/crypto/sha1.c
>>>> +++ b/crypto/sha1.c
>>>
>>> [ ... ]
>>>
>>>> @@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
>>>>    static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
>>>>    				   const u8 *raw_key, unsigned int keylen)
>>>>    {
>>>> +	if (fips_hmac_keylen_disallowed(keylen))
>>>> +		return -EINVAL;
>>>> +
>>>>    	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
>>>>    	return 0;
>>>>    }
>>>
>>> [Severity: Medium]
>>> Does enforcing fips_hmac_keylen_disallowed() only in
>>> crypto_hmac_sha1_setkey() break hardware hmac(sha1) drivers under
>>> CONFIG_CRYPTO_SELFTESTS_FULL with fips=1?
>>>
>>> In FIPS mode, generate_random_hash_testvec() fuzzes keys of 1..80 bytes
>>> against hmac-sha1-lib, which now returns -EINVAL for keys under 14 bytes.
>>> Hardware drivers without CRYPTO_ALG_NEED_FALLBACK (e.g., caamhash.c) accept
>>> those keys, causing test_ahash_vec_cfg() to fail and alg_test() to panic.
>>
>> As far as I can see, my patches restore the behavior that we had in kernels
>> before 6.17, so this problem should have been there in the past already,
>> shouldn't it? If so, I wonder why nobody has reported this problem in the
>> past?
> 
> It apparently required booting the kernel with fips=1, loading a
> hardware offload driver implementing a HMAC algorithm, *and* having
> CONFIG_CRYPTO_SELFTESTS_FULL=y in the kconfig.  fips=1 and hardware
> offload drivers are each their own niches, and each of those niches
> tends not to bother enabling the full self-tests.  Some of the offload
> drivers are not even tested or used at all.  So the intersection of all
> those is quite tiny.
> 
>>> Higher-priority hardware hmac(sha1) drivers also continue to accept short
>>> keys at runtime in FIPS mode.  Enforcing fips_hmac_keylen_disallowed()
>>> centrally in crypto_shash_setkey() and crypto_ahash_setkey() for hmac(...)
>>> algorithms would cover software, library, and hardware drivers uniformly.
>> Herbert, Eric, what do you think of this suggestion? Shall I also prepare a
>> patch that checks the key length in the generic crypto_shash_setkey() and
>> crypto_ahash_setkey() functions? Or should we check the key length in the
>> hardware drivers instead?
> 
> If your FIPS lab is fine with this patchset, let's just go with this
> patchset for now.  It at least avoids adding even more overhead to
> crypto_shash for algorithms that don't need it.
Ok, then let's keep this patch set as it currently is. If someone runs into 
the described scenario, we can still add more patches on top later.

  Thanks,
   Thomas

