Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723482;
	b=qYVnpQ7uFBz/nMUWNnZawuykOFISojtw/Y4ovaWZjVWnY94jaqPQcKfW+jtSZXmpnJIB
	 /OdfnjB4ItBk2nfFpg+PBA1684W3NrqZbad0v0aNIYk9gJ4PVBfqcmk8yFPaczrLm7A0O
	 WmMPBE9h8DF79KSBt7wJRuHsGCClc5KN2Rr9oY/fcsweaDdlzxCdU9fk06WkBMnQTyQ8j
	 8vghuB60AfK4hYf4RvPsNe0cdNJ63nPliFP1m5x3cdprIzveYFN2RZA+++JGWS1oPNOiN
	 ykCBqPr5spf2lcrcEidY6ImbFswC70JovzFJZtig0kFPlNn3aLe1NCTMk+2RAJrFDxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723482;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dfG/oGLt0QlZ1mol7xQsqjB0wVWO9V10OBjV0UwXBYA=;
	b=UGYa1v6fTMcpd05wNfPt0aS1nAcPdO9qVBEBR69upbEmfjJP2zrfshvYf3lJRIuWzlO3
	 /lFVtKNuNHKcftx5gFHb6tN3GjTKIwxjhfvgJ1vqEbGqtaryYcB9gMBkNItIq8koZbiv6
	 R57fM5mo2zV799Eb7oj+NKZw9bciwio/O2kds8BXyyYjyL48SaWFU5+TzMwbSoUYbizzq
	 m6eoRFI/zM4UMJJhmMDcFs24TWScQVXLN+Gtaorw7EoBRxV4qNCfEucw3zU0HZH/uP5VR
	 ZXZ6B8atgP87x4IlXU1PrhpG3eZQX62KOXaCSIDmiLYFNR4LgWh/N9ZVi0hNtV8Im6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H8Cw9ozb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="YIjh/ANA";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C4D606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 09:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H8Cw9ozb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YIjh/ANA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796723481;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=dfG/oGLt0QlZ1mol7xQsqjB0wVWO9V10OBjV0UwXBYA=;
	b=H8Cw9ozbYGGzwaDs200nsHwaLORBo0JEEfQh71JF5IWXtosR9XyhgIdmPyX8VZJwxxMA8g
	Vm6kmx5k4IgcZgn88lxDbSzy+0zvRbd6qNeM9mGJz00aqJM9boCBVONIpFso8gJVjtLWE/
	glJXngIubz0PdytWsZ6m/rVAQmcS2eU=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-244-RoU1waDsMW-vuj2YJ45TCg-1; Tue, 8 Dec 2026 09:51:17 +0000
X-MC-Unique: RoU1waDsMW-vuj2YJ45TCg-1
X-Mimecast-MFC-AGG-ID: RoU1waDsMW-vuj2YJ45TCg_1796723476
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48df02b91f9so502594f8f.1
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 01:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796723476; x=1797328276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfG/oGLt0QlZ1mol7xQsqjB0wVWO9V10OBjV0UwXBYA=;
        b=YIjh/ANAVlNr9BLbo/ZY/g29k+hRqrVkSiflMSxQoCYUkf1tauhH9V39XLXRkQOMot
         XyTTr7K2p/8SMvyrksC9/BXQ8ToHYcuXpB/UwZZt7RUSPJDn3fM4EjEd8qYHLUMdf2I0
         XOlTCeDv4H3Hh/A9rSHEpOy1cRDqtF6YU3s5jFx+ItApl3dGCx7tpe3n41qQJ0tqNLNO
         cHqXd21xzbKcFqcUQycZbT0y95iXMpaqF+hM8DkupmcNoLlARSb4G640d0FmFPKj4cB7
         z9o6lT5a/zBLCfcTQZxmu5TRt3nTmRANVWABNFoFCiz/v620eaQFVha3Pq2ccMZkKuYU
         FqoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723476; x=1797328276;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfG/oGLt0QlZ1mol7xQsqjB0wVWO9V10OBjV0UwXBYA=;
        b=XPVNpYZtYKSotkMG6Wj/F3ErZF6WQrzIw0i+MuqM48RLr+0ATkqhS3LRhsmgFYtZhe
         W5vyScndc1prFwsfsDSOFuepAtgqUpXPIoikN6FRgvJOt88iZsFSFRwr36E2C0PuzCvC
         cSzt+mlmdEbFOyaJC4MMbjFvqL7rJQYEYhDvq/KMteyLg3F7/iBJ9DLXaVPOW+/3uviC
         Aw90HiDEDph3kIXtEnM51E5G1NnEwDQpZFzObZyQ3fraeo5eRQEUTzbyWOjVF/KRTny1
         IMun/G2SawibMbUPlSOS2067OorZ6V/in6KRVJ2xymYC9woc+cmRmYye2iX2AoogkX8I
         ISlA==
X-Forwarded-Encrypted: i=1; AL+hErF13hvBFRO5ZdWXQdhEKWMuci3tnGUBE1/JfP+bEeZaUyIbDFZ8wMAEJIR73EADzflql18P95eQChd6MOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVHCgwb6C5sMCXyzKSErA4jXfH7441qs4XrrdeDqoS2lgNTiFA
	xMaFpAikdTYn8VrAFl8UouLvMnNaPLxCUh4lwSH4Qne0XycTay7BLbzICMUTVr8gzwRGSytETWj
	3PvAizV4fCKpi4iujV830h+7tA9RaKcrlmUZqew8XDJ+neOV0Ypzw/Khi/kjfl/EybA==
X-Gm-Gg: AZFdTZdASVrBfv7/uo4SuuUB3gV6ycXh/ul+dkdd67r2W/d40FYC3KW0Vf3o9+5bIRI
	5/HgptSX3CAdWCTnMGeSReju4Kz2mezfDLnbewtMgpP3cvh9BRKQU4Oli4lvwyz6+aCdSGyBiVD
	bxA8XVuZ0oIEeDEQaKKQjdwN2djYVrP+yjnOYqyRiPZ+pf1yiOHevwq3+OkCzPB1wgWtnUn9uQ9
	X4QEpT0eqn7O+CTjDZ9IYBsDzQLqh+f13lRyQJJfwVyI+N8Js9tGCvKT8YiwKFdUMNt80JH6M0w
	IdiF1uWJzO+fn1KW5AB3URQg9T9yVCo5oyZukPFAkz9/40662QTuglISi8cr6L8FhS968tzBxSC
	yV6RrIpq/YJdLy5uyt99ZRv1dbe6ew9CRhY997Klt0VoU
X-Received: by 2002:a5d:6f1a:0:b0:4a9:9a59:c7a6 with SMTP id ffacd0b85a97d-4dd7c012b6amr4960390f8f.16.1796723475995;
        Tue, 08 Dec 2026 01:51:15 -0800 (PST)
X-Received: by 2002:a5d:6f1a:0:b0:4a9:9a59:c7a6 with SMTP id ffacd0b85a97d-4dd7c012b6amr4960347f8f.16.1796723475580;
        Tue, 08 Dec 2026 01:51:15 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.217])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28831737f8f.23.2026.12.08.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:51:14 -0800 (PST)
Message-ID: <bee89fd0-c158-4c5f-ae2d-6c32fa2b51f8@redhat.com>
Date: Tue, 8 Dec 2026 10:51:13 +0100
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
To: sashiko-reviews@lists.linux.dev, Herbert Xu
 <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Biggers <ebiggers@kernel.org>
References: <20261203093316.97847-1-thuth@redhat.com>
 <20261203093316.97847-3-thuth@redhat.com> <sashiko-outbox-247502@kernel.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <sashiko-outbox-247502@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 03.12.26 um 10:50 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] crypto: per-driver FIPS check in crypto_hmac_sha1_setkey()
>    skips HW drivers
> --
> 
> commit d6b7b3a077cba610436db798132876d0dbc2035d
> Author: Thomas Huth <thuth@redhat.com>
> 
> crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
> 
> This commit adds a FIPS minimum key length check to
> crypto_hmac_sha1_setkey() so hmac-sha1-lib rejects keys shorter than
> 112 bits in FIPS mode.
> 
>> diff --git a/crypto/sha1.c b/crypto/sha1.c
>> index 4fbf61cf03709..83eb405f011f0 100644
>> --- a/crypto/sha1.c
>> +++ b/crypto/sha1.c
> 
> [ ... ]
> 
>> @@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
>>   static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
>>   				   const u8 *raw_key, unsigned int keylen)
>>   {
>> +	if (fips_hmac_keylen_disallowed(keylen))
>> +		return -EINVAL;
>> +
>>   	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
>>   	return 0;
>>   }
> 
> [Severity: Medium]
> Does enforcing fips_hmac_keylen_disallowed() only in
> crypto_hmac_sha1_setkey() break hardware hmac(sha1) drivers under
> CONFIG_CRYPTO_SELFTESTS_FULL with fips=1?
> 
> In FIPS mode, generate_random_hash_testvec() fuzzes keys of 1..80 bytes
> against hmac-sha1-lib, which now returns -EINVAL for keys under 14 bytes.
> Hardware drivers without CRYPTO_ALG_NEED_FALLBACK (e.g., caamhash.c) accept
> those keys, causing test_ahash_vec_cfg() to fail and alg_test() to panic.

As far as I can see, my patches restore the behavior that we had in kernels 
before 6.17, so this problem should have been there in the past already, 
shouldn't it? If so, I wonder why nobody has reported this problem in the past?

> Higher-priority hardware hmac(sha1) drivers also continue to accept short
> keys at runtime in FIPS mode.  Enforcing fips_hmac_keylen_disallowed()
> centrally in crypto_shash_setkey() and crypto_ahash_setkey() for hmac(...)
> algorithms would cover software, library, and hardware drivers uniformly.
Herbert, Eric, what do you think of this suggestion? Shall I also prepare a 
patch that checks the key length in the generic crypto_shash_setkey() and 
crypto_ahash_setkey() functions? Or should we check the key length in the 
hardware drivers instead?

  Thomas


