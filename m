Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495333;
	b=dZUx9tpWueqKcREDiGA9Ez9nGvWkGo99p4cca7Yftdo6bO6jiFXgeoFQ9OTEt9rnJSKi
	 c1d1+khNg/SmQigSzGD1P8m+m75agpQsFmEf4mC7TI9KkN1n7tqdZuC2Xon+0eDAL75x1
	 qrvDgpWe0FoYzotRQZGZvAyIglTOpuQQaZdWbM+8i5paQNQOouvb535tRd56iDGtAacit
	 p7DFyngzstFyjXS3s0XNEZX0g2kXQY4dEO5UDCZllkE8aFnvT5N0oWYycOQLvfV80cyMA
	 uvfGRWfAqoyXd1A2xnxyJGyzc47LCqXqq4VZQqYnqz/btRlYZjJ1TlakR1NAgm/2zxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
	b=yLj9OOrT8eA88D2vk/q+MHjN+ZGwzvqK2Ywa+Sw8Uyx5TXXOr9gdyyVXU7Gb/6mAurkk
	 fR7LUkbPLHAXuJQTkDD6QtedqFEokmRszAnI+PEU2rfZZQhmD5niVeSu6eHgXXFyXLFiw
	 u5+d5sE7ljuyhWKq3W0pWfgD+tlJM1pqlcCvWjQK7lImigloZMqITDdrx0HYM8Gz6ZR2j
	 YZJ4SDB/tEJa54zp55GQtGGkRiL82QmaLn8+b9Juh252Te0LlYjHWqgu80p19XbDlwPJC
	 bEdIFEurxtPTn3isaUTkeDmePSgef3w/09AR9q93Z5Gs41BKXzZQ+05wx/p6Bv7EhgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWzNtvOR;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FEF606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 08:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWzNtvOR
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so269779a91.2
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 00:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495332; x=1798100132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=TWzNtvOR+AePGNkpmz2fCBSKxFmjTJG5tgwwkyZ0AOlCeX/sxwCmwX//Q+3yZnfgu3
         ECBOc264HF7SWPpEsOYAxYWfD+Sr5Vh/0tlJuUqQQxGeKDHCNn/mtRlYUkPNG7lYiwPX
         ajwhnwGf+GOxixi/oS8t1p1IEpV+yJp+2nEjCghQEIl5KzI9EVmXJAC8KS6obYcumILF
         lD1v4zZSE7yLTSP6abm+ATlKOb5LH8nMuKGCFO0Pww/COnTRibO08BWYNUSEihtec75c
         h/sg0/aufoonT6XHUuHKrzzeyIHnuUwdAWmsuU6ULyb/wWZC6Vkc6rSSwZ+x0mbtSPLk
         7lNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495333; x=1798100133;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=nDujDPGTpcpzMm6GOgtCy4OS21FNga0UIX0tQQIQoSddMnk8FjH6yejTsd1hn/7Stx
         fcONJ3QDSe0hSsV/wAEBG4XxMATffNEwPNy5JlxODsj3z2Ty+9ymfaumvYCJ9waU9gvt
         6l1mVzNm17+lKXx8ec6t07Ec5tjTIx1qwberl55Xb6wtz7xSzcVb7TInAbQk8MOyQJGm
         dDK+FJSlZVRtUrFMUAD/9994xzRhbNHbpsQPIE2odOUFNEOmYLap0K6tkFA/aD/Rv/gb
         5oNlU5Kxph63G8J8za9z2iopAk9cE0oPt+oUjyHGCL3HMbzxZ1r8Q54m2TvFLsBWGYzw
         Livg==
X-Forwarded-Encrypted: i=1; AL+hErGZx5XdwuKTBdecdScB2mNLHim/I9ZyKpeCKG3x66cJfbMkHpwx0yDxjApYCh286krk86JNMVX4Q2nGTUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZgZJYnAadkmOYIeX4fkrDMqroho87vPzPMPsTspx9z1fS0SV+
	TX0b/7D73evJCVG8d74YyM5o98UecWx2Kj5bWqiO08ubqQIYIcYMBrMi
X-Gm-Gg: AZFdTZf8Cbjj438DtTysxsewgE+YeYZ3F7wfKFDeYtL8y7NXqG5Glf/dVXpahVt0IEa
	7gKWhAXP5TrplINMyS1Y155kBbIYUI06fttomYWgYnZCE9WxrzST2ZwPVQHPntzEVbY5iMFLlyj
	ZPjhWdGtJboP4GwaZeVt8rD+XewriVyxxiRhaCT82oMEe23yJIhR8zOxuZcYteoswlKwNSJ3XLg
	/EnxXsYeCY9qWiwT+iP2wj88qz0nlnmDALkt5qnXofozz3sCfafopEF9p+iwYJBMP4tKa6n5MCK
	7fq655sloRvv5h2SOynCmKr14RC1YvyIDRHD6mwtl/JWElyvEfUh0oEh2RXu7FW4KrhtvJ+6mps
	l6f+iC14WSu1h/EqzXRaDDSssr/5d6YmVWiLEj0QBLVYbv6Fb1txf+UTcO2t26BuC3W1lFNgImq
	dYB90lIje7i7vlAFnIt155fyyolL+kLaLQDo1F2xgWjeUv4kIEEJls4SbV1m9yLKpTS5Mi3z/AQ
	OoUyVTmPHpaRbSoOnVHPFwih7shU6ZCtQIKsAv2HA076uxDRIepZ+QHaePSCb7i+1Xhw2p9+d8K
	AuJpONYHYN8kOnfdtkL8d8sMp6zg4VbBkBoaszVdtt7B8UhADeczCyFnSvT8zyB43g5zhjj5uH9
	7rlIquwHZlA9aLBE4XsB9fX3gYM0DfNiqk3l0oMcF+crQsoqxp5Vr+j+tHghdys+htA==
X-Received: by 2002:a17:90a:58f:b0:3b9:4632:5772 with SMTP id 98e67ed59e1d1-3b96fe3ad33mr651026a91.16.1797495332319;
        Thu, 17 Dec 2026 00:15:32 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm15257440a91.11.2026.12.17.00.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:15:31 -0800 (PST)
Message-ID: <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
Date: Thu, 17 Dec 2026 15:15:25 +0700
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
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
To: Eric Biggers <ebiggers@kernel.org>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216195526.GD2008@quark>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261216195526.GD2008@quark>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2569 BE 02:55, Eric Biggers wrote:
> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
> 
> Has this been tested with any specific kernel feature, with benchmark
> results showing that it actually improves performance over the existing
> optimized CPU-based code?  In almost every case this style of offload
> driver has actually turned out to be slower, sometimes by a lot.
> 
> Also note that SHA-1 is very outdated and rarely used anymore.
> 
> - Eric

Thank you for the review and feedback.

I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
hmac-sha1-sun8i-ce against hmac-sha1-lib and 
hmac-sha256-sun8i-ce against hmac-sha256-lib,
and as you expected, the hardware offload driver is slower across all
tested sizes.

I also ran tcrypt (mode=400) to compare hashes offload driver that already 
exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
and as expected, the offload driver can't outperform CPU-based.

Given that, I'm curious about the longer term direction. Are we actively
trying to phase out this style of offload driver when it can't outperform
CPU-based code, and how should contributors think about existing hardware
crypto engine like sun8i-ce going forward?

Regarding this series.
- I agree that SHA-1 is outdated, so I'm dropping patch 3.
- Since hmac-sha256-sun8i-ce is slower than hmac-sha256-lib, I will drop 
patch 3 as well.
- However, I would like to keep patch 1 and 2, enable hardware padding,
as free up an extra sg entry is still useful improvement for hash that 
already supported by the driver.

If that sound reasonable, I will rework on patch 1-2 stand on their own
and send v2.

Best regards,
Woradorn
