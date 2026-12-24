Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111746;
	b=o0H5fzRKrGVKTOtW0LyDrpDunlK2R3EACzRdffDEHxS+i17TvZHE0ZiMupU3D8V+vKlP
	 f0AGViMUnKPldxPLSM6AQW+cjooduEWsYgkf8hlH+JNmr1h3VHmZ2w3K5h6qT65iCn70H
	 Sj80EJhM9aehXZ3POodkORk9ePklYujFCo8778HZm7FL2SSQc2qoBrd+PMbRnNtkj+J8s
	 PWvlhosieWlgwCZlWRD4//y9QIDMKVeRfzm4WmF15ZyfdH2GLD9oJAIEM/PNUxX5TwUGs
	 tqLxr2DEelVPvtflihyzsAOKFtFNjxQWnyEAIBsfG782L19vP8kJcG3UPDmcEh3jXzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
	b=aDeMkR6+W2ZQj7jcwn3zeag8EGuGW8/z1RHJD/mYbYS3srtBorCLIBM/MKRCrHBr9bUn
	 fMFxDns5o8hQK5ZVLmJt5M6w+9v/OZtLLNIxL8Uu9Y/rGteG2vV1htDVsCVT+eZRR9vRN
	 xahIwHivZqicdvWAqAiAJZv26qNk3cUYF6sFciCHx1tJbh6hythv1U3mhP4urhSbsgN/j
	 u37G90ToxCkyaEcHBurQKgl+qcXtT6Ys9LCxAT8bKOUQde29NFHc09g3aTzqMG9ioG8jb
	 S8lSHOmQz8ASBVHLbrIVRTF/iAZYmVdb1sSgYjtr1qmx4QQ1aKYkABIP8gCjErtQbiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qn0b9d2E;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AE6606A320
	for <linux-crypto@vger.kernel.org>; Thu, 24 Dec 2026 11:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AE6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qn0b9d2E
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so24226945e9.2
        for <linux-crypto@vger.kernel.org>; Thu, 24 Dec 2026 03:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111744; x=1798716544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
        b=qn0b9d2Esl1jVRv7o5h51C/rd4b+jW89JzIMl1BrjzxM4gPBp4TNTYIShgez5LMeyJ
         FurQTeN50fcEgvXoRmG7Gvjsc6ujvBiuHDVZzF0DA8+nI7T/0L7gat11XjUCdN0KHSKK
         Ggi1AncKUMZeD4NV+lZTkhKK0mc3u4XWDiaPmIwXwB29OOtqOdWWgiRJxSVilWQcT1Rd
         JrNvCYjANDCmDZm/eZn6OD4VrINQTQ9w5rjBQ7kEx5FXIkmB+IRY2/eBzgaOpC5hXyT+
         JzZ9a7gx1op0Vx1dvsJnEE6ZFA9lXzpmt5qmUN4B1bZpg2mghoSKvAsTlWOjLo0cCfDl
         PuTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111744; x=1798716544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
        b=tPoKiNt6kx0sls033DnGseDSX87ReWMvmWq2i7RDLdMz7OLtf/qW1mUzJhdbU1XMKj
         XlTJXUri67qU8OACnMjfxig+J4ZjDjzcRPorD7RFcVGzcMIsVZBpzf3fz8ACoE5vkyew
         5SPXu+TJ5/ISi1ce6KuvHEjTitb7CW8dTzkoHltquYYW0p7ynrd/5reKXQeZyqoT+4tL
         T92kqVPNT6uRZ8nfEXSM7+NSPLDrw5G+tkPzXOjWi5Fpnec9d0Kp5rISrkfN2zXgManB
         wpPllO9j5WUuEQVPAWlZEdRvEPUMY5zZM88mj7AJS/7KQeLPgeuMIodHu+qnJy7OlRwi
         VoLw==
X-Forwarded-Encrypted: i=1; AL+hErFLCR1P57FkJmyzXRTU5+JIN3YR2HV98EiW6uLZBtCBgmFUfga7zFcjXZemSC958ErDnpr9xvRXyUGGnU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR1aZ96Z6CyB3IOxaWgQGBv//Mb+KGo9KjVIjmCffBo8G84U31
	C74eAvKilnJ9Lzvg6oBDf/hOY04p8NZCj5O8+q/ZooNJ8PKPbl2eQW3R
X-Gm-Gg: AZFdTZcICYM+4rf2Dz6YnM64lpsPyvV6Ce3H+CjCf4evOj5S2GViFZnMFYzp9L+SU1c
	7uDCCfD7jUsBJfhBKwcFg7HfCRI54Yw93baWAtjpuu0SYAELqtWKBaY/y7YHhduBebmTftOXMXM
	Fypa3dsFKZk8kAgwn/q6W6cCnzZ3nUNtvEpkzHlbQMzfBXvk6od/Y8GGCGD319bwHHHFBNCbgRT
	VQPXq+rx2FfwfCKQDD/LrdleRnBQJjZlEyQaQQZnSPxnlaBP++9SBUPbZcesQIY9gXgjqhlr/Pr
	zv4pNvHhyCQcRrOb/TCn7riSrbH4ymgCidibYxYcXfpUWBQ2UWDunbUGf7YpjNslk2gNn+Ab7hW
	KDNLahr9wvPBeWeqR1nPzWkQ6nEzDbE6AJr6ijD3eDENzs5iY2AVrgCWua6MG9D8idPVFi7WtEM
	cc4RzY8J3AVIQ/bK5hcRgfZP1PZXws8yzA+SlqtUXXNp8yIyG7KeOFsOIMWHVDDDDpXe6BRLRa2
	OxlPywwOhR4ZKhVQtn1XcIVyr4U5Pm/UJ+u9nlR7/BzYZWyGgZpaWUgPJXkl71OjrQQItsgFS5Z
	QQYOB8x84U8U0Y29uI9BFnRCWYItvZXhazeZKtbgGE1ybODc7fkq3hZb4ef5BW4fRGuSmjWANY4
	=
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr146224185e9.33.1798111744168;
        Thu, 24 Dec 2026 03:29:04 -0800 (PST)
Received: from [192.168.2.14] (85-70-151-113.rcd.o2.cz. [85.70.151.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm29588170f8f.27.2026.12.24.03.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:29:03 -0800 (PST)
Message-ID: <a81845a6-a0ab-404e-ba7c-e8c317edfcb8@gmail.com>
Date: Thu, 24 Dec 2026 12:29:02 +0100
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
Subject: Re: [PATCH 0/5] crypto: Remove the obsolete block ciphers
To: Eric Biggers <ebiggers@kernel.org>,
 Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
 Ard Biesheuvel <ardb@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1798010647.git.laveeshb@laveeshbansal.com>
 <20261223205249.GH6642@quark>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <20261223205249.GH6642@quark>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 9:52 PM, Eric Biggers wrote:

...
>> Laveesh Bansal (5):
>>    crypto: anubis - Remove the Anubis cipher
>>    crypto: khazad - Remove the Khazad cipher
>>    crypto: seed - Remove the SEED cipher
>>    crypto: tea - Remove the TEA, XTEA and XETA ciphers
>>    crypto: Kconfig - Remove CRYPTO_USER_API_ENABLE_OBSOLETE

...

> Anyway, besides those nits this looks good unless the dm-crypt or
> cryptsetup folks have concerns.

For cryptsetup, I think these can be removed.

It would be nice if we kept the possibility of compiling an out-of-tree
cipher module (and I know it is possible today) if anyone needs it for some
special applications (or experiments).
But for mainline, remove it (if there is no other internal kernel user).

Milan

