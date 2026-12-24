Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074972;
	b=WHY6rT7PglleuVq2UIBwQKvTj38o0Jpu5654W6le8uue397knzcAACkAqw6KQBi9RS1b
	 I45zQPVpNiDEyAIbq8Olr7ZTb5rGgWAym8dSqOredZNWkK++jaFRhcwmCCBvmPQpzTeLH
	 LEVpf5yhmP6t1wRBuGV45XLZs5R4EhAeJ16DdvYIe9F9wiwJaSIqxEXESV6qtcz1GjHLJ
	 kR7V6lYhEjUWzjVruFe7dq718Je7dUzQCFC+DnkokrogoU0aScDbYm1HiFAc8jwt/41X0
	 aOIpK0GGjLQmAj50x4RRr3susRNqD2LPmcg/Gjs4OOASKG7VcI7L1b62KvA+u9ojv4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=AYKRtHG9QEGiz6G7XDLC4GXUFzkLA6WY7Fm3fwp1Ijg=;
	b=v3Uoq2TeG5uZPpBraKQ9mvFxUCBd3KOx0KKRvAI5Im4psUC/zKFyEYQukSSPCqT3gW9j
	 SwoNx76kYlqaJoRi2k/qU7zv2HzL0hRBSou2P35YNWaOndQ9MJ86bFqYxKmtss0CxXYvu
	 eidARXgtnfFrkPnevvwbwh9B8GxwGCTIqeshy98KlJt1rREsJSkQlB+Am5fV6AHHTWimo
	 RfeGe16H8p1TJ110/snGffgqE/0/t3mXFxouyM4CV/FUeDQY7LLKdUtgOYkkWV5vLSI2i
	 gilY6TsHZXRCX0Us100Zjl7jKHkG3mD4PQ10yISzxkta81mdmpn3DnVT/S8DioQv0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thz7VrWW;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66CD606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 24 Dec 2026 01:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thz7VrWW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so2025154eec.1
        for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 17:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074971; x=1798679771; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYKRtHG9QEGiz6G7XDLC4GXUFzkLA6WY7Fm3fwp1Ijg=;
        b=thz7VrWWXnqmmKI0826U3xUt6ON5f5P6OxyOjmaMEJt9fM/FNhpxJWqlVHlCIxbkfd
         3xyk3i+ZKqh9xoMRLE1b72gGNHaAR2RF6QJ+niIvmU1Og8Sb8AAfflZnZFwtHiDOhesA
         sSg4L6HzrpkEk75kDaCaeZZEf1PyXbS471KDnlaICFNjGbDbJgOFhchLnDe6QBmtt+ZB
         782MhoM4UvxhdkTlugStLCrjU+Ln9st2uTuPy52i6LlBn+hyR6AQZeqQ84p+N13S5yYe
         vZfA3mcSoDZIKkkS+t9N0S3IBsyiezXyVl3Xb2t/UQ8f+YsPCMbWUnKZ8wEvNK3nb8tY
         Anmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074971; x=1798679771;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYKRtHG9QEGiz6G7XDLC4GXUFzkLA6WY7Fm3fwp1Ijg=;
        b=j3xnXkFPwVX5mtYA6PjoazNtNnhu2kaBJ6YOCAN1+YQuCYW8a1TpHlAwhgOSRmIG2D
         Pihi2YaPcxR8yjpEsfIN1NWpfn8y4MTeFWZMk8xqnR57JQcSjwp+t9XKVGCzFfeu4wWo
         qQKmLJLaudpH27xBz4lMNG6zYUPeqQDY6giFKHs5Ejgk3gpQa67sc5wz6qcdCYRz+0aj
         XzZu0mGvJ5jh+gLeNEhDGwHPBC60oBupN42RxizKarO+1zzUWOQfTR9PGwMVDtvCVSmN
         +RUgBx1c8b7+qN0lvRTJiNU7P6POVMf9Mz0N9ufnYcvqplxc4D7Y3XBN99GHowyT2LRc
         jIjg==
X-Forwarded-Encrypted: i=1; AL+hErHbuGi46v3eQbuuy21Jg434YjFr9vO6tWnXqpA+jgwHPUKLGdopK/o3bUVPu9agU23jC82TqxsTSsCH29Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzW7Frn9b1P5l3vo82Njfb5UGcNnzCAG9liyCOGhXCPf24a2DQ
	GtwUkeuJrspq/AtwluHAxVMkssaGONztFGpi2dddrq6dqx77lnzAvt+G
X-Gm-Gg: AZFdTZd1Reeu0abLWHuI1oAXBelksONQTFyo2fZAFQpVb8SIUygtlpqmNK53SJtHK1c
	/sZbtnDIHYqsjOvb9JBMP+tOcVD0D9oHS2riZlZIoP0dkgkeap4FL6jFmB7WEsNy0e8mt8NKUEE
	zlkujLlwHE8jFt1ltA56sXkOYcVibgWzIj7Bz7jGjRcMXpulQIdVk2hh/bQPFXrlppzhjJ8aBa7
	f258wKBLnuDlkhAh11k8bjg1Dnw/bNUTVR/8EWjrQHo4CNOGCGJl1aQja5lerzkYvFgPmLnCA/R
	C4OJGx5hg5jsFTVXBV+ew+YjFSenEZhxrXq2xBBp36KdzFH2lo2nzo/6EowwcO+LZJAIN9wqaeT
	1LJsEICMvWmNelZI0YIcqEpsWXhb0ptVTE1sorwYoMhjRi/+qL5CFI7Yr43IJJy1inGXkUD+fpr
	PEi9POseh4ixmL/zMfgBOgFkogn+bOiqrLKFslfOqgdYn96RvWgoFh8wOgYmqDy1OZRIeZ9pSpS
	DkQ2S/RKh/Dla4GyA8a9u1xsntzWvq8M/MRk8wRTHqW+RXgbC8mHZ3SHtVIx2DVbVhVViM7TjUB
	hanTAlvatacH0zB9/1xxBGsOzX490QX4cYLLJwalUZ1As1firCwkQiJfunLbnvRYkpRKYClTvB3
	igl2Rwy1NvYPlZ1DUNsgJd4OQqCA=
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr9565630eec.25.1798074970829;
        Wed, 23 Dec 2026 17:16:10 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm5608321eec.5.2026.12.23.17.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:16:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, Forest Huang <foresthhys@163.com>
Subject:
 Re: [PATCH v2] crypto: aes-xts: honor continuation requests in xts-aes-lib
Date: Thu, 24 Dec 2026 09:16:07 +0800
Message-ID: <179807496796.59561.3401500516504701410@mail.gmail.com>
In-Reply-To: <20261223183753.GA2660@quark>
References: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>
 <20261223183753.GA2660@quark>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Eric,

Thanks for the pointer. I missed the earlier thread; I'll drop this patch
and leave the generic continuation rejection to Forest's series.

Thanks,
Ruofan
