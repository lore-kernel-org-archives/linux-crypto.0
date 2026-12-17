Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500722;
	b=oO0oUZOigWl0LdNK8tzKFJC4A0nHRKeCSrEj0ggJBmMfJCBSMhT0pbIvIU/XCT/N7g1S
	 esCot8XaAIoYjUcaXq+izO3E939lmbjvnJaydMhfBh2S9R7w/PjkTslXqpZWKz1y1lH1V
	 1s9eUn7tHpvr+WObw9Ir6I2xvCKvYb1ot9aRmmuyFjPD5bcD3zJoh2Ra2cOgz8URxSPiN
	 8K1TK/PJNA6jPZGcr8AvD3TE+QgmZm8wjWp3wwvB6E6FKvFAQTZauOoBJTwFBHAkGU5DH
	 OnOIGyEP+vR2nfzcKecBGjD+0cYoMTC6By4K+g+Q/9RIdRNq47fMeEGJSoc8p607aIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
	b=1KWUEpvWTVXyoCcFxBcSJw2PK40aOAagpuJ5No5WIAczO/kruRA+NgOfNxYnQ0ye7Awr
	 ZaOvjKVIswkHG9qPt1waCd+NsS0iWjusbDYgwZIDXbX1rmOT37qx79b7CSA0THUOc83wS
	 AhdJM1AxrUx6AZhN7ST919Pu/0orDIeKKMQZMvKPEejB7H3fNXNAOA3JrgkWgS+y+19rV
	 CTOc+3Q8uHDRl3kWvqU2EYuPSoIErRjS6xy9gM3OmYD9DQmsvTCs+SJwSufZ01nGvT1IR
	 czUOpo1jrbCMSo/MltwCuYnNZzLcO9e0eeHZEAUwUx+/oaFyJOiSBFxVsxWsg2GE7EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StQ7jB38;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4539C606A32E
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 09:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4539C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StQ7jB38
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b586179dso325302a12.1
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 01:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500721; x=1798105521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=StQ7jB38fB/pf6GJHO8vXpPw4zJR6WwbI0o43B0Lq7wSSuIitTI0CpIPaER+qkQ16y
         8q2DY98lrMFUD4LdwoaJ1x9xG4SvKkpjtrh4rFrdNWzYR2JtZeohrHraK29G/sUGbW38
         GzkscnfHuieBaglvbzB0xrMf9XH8FkkHawbHzY6dGKN8YPh0wV8hKv+fj5fi+AqvP+9A
         KjLrJ0zG36RLPVjbNZSxqkYCp0mfHBwb1QN8qraf0tGxV2nXAJxiOwmKc4BYTpznKPLk
         cwCCsDlERkF4lbLVJXvGQaIz5g3h1fuEwkkxq0/kke1775VtIsENKlTuLRzaMzl6Zdx9
         Dlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500721; x=1798105521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=AZRhACq5SFApbWwkp0mRc4xJsdOlNykl4I+jR+mXFqQd9mOP7hQUgF9SkAeINdUMCN
         EFHqEyWR5fFiXFlfyX3Kt/c8zZeAYCuT/7z0G0Alff/h8XstKx8aUOQkUw7i9j169PJq
         Y/6YKT61JVQO7ht4fpIAbH8z8qrC3851206L4dCWCB2X19AYuvGHgC8YwHXVL/WZnWGd
         s1ckO6ekPg1+1z9fgKj+qCTtG6M7wfR6gRiqnbBiKFbtq8zSnteuxc+iVQ9xjRP+XHvW
         mV9xYZ5IQdTTnrqx+GFWRCWegwW59CmU1yMf+Xa+Gi0BT27mQ3avOeVYjpQzPzVVZjWU
         uFSg==
X-Forwarded-Encrypted: i=1; AL+hErGuXylf+2vOcIQJcnBgUXlg75+o2triTdsvvbN1svfJ8UhhexWW+vks7OlkYlIEQAdY10xb9kot56w4qzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaSe+ayjoFNmKFj/lFmWKfHa8aNnKbx9VoOP7eFDf835B77Mh0
	0iHqB8NQsaCMBGQlfuJcyIJXlAL4Z5EcCawvjoTUmHnZuiKBP2K/jIFv
X-Gm-Gg: AZFdTZdY0GTZYjm1d7P3/nGEyiPKc823IVueYm4UJ90mhxPPoiXosyzWk20w1FZNcb7
	WyjLFLueYZTj76E7ZAoAbSRnH/F/91RPc+GD6kObpaBhi09gUDm4+Czd9gpEgZ3rH9nvRK0grPP
	o56NmS3cKKY0/FQJzAyhF7yd5OKjjNlciY4+KYcd2oRrzeevSzvaG7HZVzM47RQsexE4/5XMIYV
	EdWzR8Zx81PzqfqfSLlHEYRNaOl8oSe67YMwVRoPxGSCMLdwgvhvBaGF7IMHxoCwRycorEBSM1G
	8S3ondsssbgCWalKmhefk4jP9Ruk4JoLIilGP1deVCvI/+CDhq84R/JtB7kRShIREePSZx+9+gh
	dJgM0YGzLxrUh/YNciPPnaBJTNyTd5jPS3X5C+zHlhExRZqlmay9LRmb4ZAhvJD1QbyLKBSxBbw
	zs3elq8D0M/DaRDdsYRzv0/Wpmhl9YjTn60kQ1p9rJaqHGzWKxOtWZNZoZeT8ViYQzh+ekARFXx
	SQ9rEKF/Nwl9mGWa7NMis28XnCfwzN/TV/Ot3LjqSp7axAdthn/lHqAAaRESkvU0O/8/tja8+Fd
	u3Hthj9Q/sGivhE6CEOUyLRxq965lPqywrq/FiwSoWK7sXpjzKNOkqbiVt82PEOQrnzs0P2CIF8
	kaxkkPzhdNy3l/8XxI75UiJn1MkfJjPgllh/UlxSM7h4i5w==
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr699396a91.28.1797500721371;
        Thu, 17 Dec 2026 01:45:21 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm15499506a91.13.2026.12.17.01.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <f625f0f1-2d3c-4340-b4e4-4ca9dbefe860@gmail.com>
Date: Thu, 17 Dec 2026 16:45:15 +0700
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
 <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
 <20261217090627.GA166480@sol>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261217090627.GA166480@sol>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2569 BE 16:06, Eric Biggers wrote:
> On Thu, Dec 17, 2026 at 03:15:25PM +0700, Woradorn Laodhanadhaworn wrote:
>> On 17/12/2569 BE 02:55, Eric Biggers wrote:
>>> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>>>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>>>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
>>>
>>> Has this been tested with any specific kernel feature, with benchmark
>>> results showing that it actually improves performance over the existing
>>> optimized CPU-based code?  In almost every case this style of offload
>>> driver has actually turned out to be slower, sometimes by a lot.
>>>
>>> Also note that SHA-1 is very outdated and rarely used anymore.
>>>
>>> - Eric
>>
>> Thank you for the review and feedback.
>>
>> I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
>> hmac-sha1-sun8i-ce against hmac-sha1-lib and 
>> hmac-sha256-sun8i-ce against hmac-sha256-lib,
>> and as you expected, the hardware offload driver is slower across all
>> tested sizes.
>>
>> I also ran tcrypt (mode=400) to compare hashes offload driver that already 
>> exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
>> and as expected, the offload driver can't outperform CPU-based.
>>
>> Given that, I'm curious about the longer term direction. Are we actively
>> trying to phase out this style of offload driver when it can't outperform
>> CPU-based code, and how should contributors think about existing hardware
>> crypto engine like sun8i-ce going forward?
> 
> Most of them are actively harmful if used (slow, buggy, etc.) and should
> just be deleted.  A lot of in-kernel code already opt outs of using
> them.  Some of them are never used anyway, even if enabled, due to their
> low cra_priority values, incompatible flags, or other reasons.
> 
> It's always been a bit of a mystery why so many drivers/crypto/ patches
> get sent (and then accepted) without a technical justification showing a
> benefit to an in-kernel user.
> 
> Perhaps you could elaborate on what led you to send these patches,
> including with a false claim that the new algorithms are "accelerated",
> despite them actually being slower than the pre-existing library code?
> Was it just the lack of benchmarking, or some other reason?
> 

Thank you for the reply and for pointing back to submitting-patches.rst.

My intent was that I saw HMAC-SHA1 and HMAC-SHA256 support in the hardware
user manual, noticed it wasn't implemented in sun8i-ce yet, and wanted to
fill that gap. I didn't benchmark against CPU *-lib upfront. I just 
assumed hardware support would be worth enabling, so I shouldn't have 
called it accelerated.

Best regards,
Woradorn


> It's probably time to add something to Documentation/ to steer people in
> the right direction regarding drivers/crypto/.
> 
> It should not even be necessary though.  I mean, "Describe your changes"
> in submitting-patches.rst already covers it:
> 
>     "... there must be an underlying problem that motivated you to do
>     this work.  Convince the reviewer that there is a problem worth
>     fixing and that it makes sense for them to read past the first
>     paragraph."
> 
>     "Describe user-visible impact."
> 
>     "Quantify optimizations and trade-offs.  If you claim improvements
>     in performance, memory consumption, stack footprint, or binary size,
>     include numbers that back them up.  But also describe non-obvious
>     costs."
> 
>     "When you submit or resubmit a patch or patch series, include the
>     complete patch description and justification for it."
> 
> Anything without that should not be accepted in the first place.
> 
> But clearly some extra explicit guidance/policy is needed here.
> 
> - Eric

