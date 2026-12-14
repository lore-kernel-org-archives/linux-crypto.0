Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255920;
	b=qtyrCUB8NL4isQYmLnSTrxe8oSPQyx++00X9unYuzgTj84s7cFuX4iryjAgoQhJSqyPo
	 qlImPq2fSvuVfIbQLkBiNe8DXmTAzEycQGf/c5kD7RGAWN9cmeJRENN9NtenekFRY+y9s
	 8Dm6NjAmA2mDlJde6u0NgarKSx/dweo6V5/xL5GVptzWUMREn9JNGB80u1Rpb19vVl6+M
	 hv9SDzdd1FZpztRM5IJQ96A1QjxVuEn1HPgncO4YsvrmXDbobyBf8YkhdnYSIob6IBbwG
	 0fUxq7cpuZEE2A/3LK/tZ1ysr0/Z/JYNSb3q/7qZNYIFSeCDBMjwOtaTD4e66mMRbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255920;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=4HCUbrp3+/tBCWNFrHRwFmsBoUBulvdxvhULu4dsxLo=;
	b=NX7OQYBYqI+mLiIXBN1x4EjcIUzRynd0yIZkfy4qhLoR3jd6lXRRZFuJqP+SZIjfx33v
	 MmS8ZAQjsAaSjRiK/A3iPSSZyx641wLfCFJe+n/rWXkoej7oGneAxASbqv1tusj8KyhK7
	 w9vzQJWf3ZXZPwWQ7jA+zAIv3hiQdiF0OcpH6psk+sdN7Yeq3GRVW91CDHk8nV1vzdZxl
	 CXycf0ZWDy7jAX7XJDz4RGonEvyvuEHF7Q8Zaw9iSChmrTEr8iCN+YibeaMQs/B2zZ7Al
	 hdJuElIx/ForQgtNH63/GC1nhb/hkHeZ3qXP9uKtgRG6RTnlblaZqhRss6vLzU62CEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYDLoMXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00649606A31D;
	Mon, 14 Dec 2026 13:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYDLoMXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1331F01563;
	Mon, 14 Dec 2026 13:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255919;
	bh=4HCUbrp3+/tBCWNFrHRwFmsBoUBulvdxvhULu4dsxLo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=cYDLoMXW6TwZX6h8CG69n8mwTvGHUTS8zbRwyvFWLGRD6hIaeHfvheNMqqa4dph1M
	 Ff4LvhX9fMvAUzhJJEMnkLoLcuY/R9il0Vyerpb4Gg5uvxCXKOzZT1Ti/s693E+Hzi
	 Sh05eFWQPDEaLHh82D0fiSqf5GXyEKvrc0pq5SMrxHgrzHdBQWd0jKuuSKOMXFEBkx
	 Ll8Bgmj76O2uAbn6+UN3oF7TocaJY/V5vX4w32JFVq8ZT8xAEiGP9Jg6dN+xqpCi0l
	 uJns3RApDE+yYvdDPhOnvsvWMFNztK84WQwlvoafIH16Fs51qXwsK4yzmPFK+KZVbW
	 PJSlrmsD0V6PA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8AD991980050;
	Mon, 14 Dec 2026 08:45:17 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 14 Dec 2026 08:45:17 -0500
X-ME-Sender: <xms:7PIfa_FxTYcyUblt--Le22r0Ruiw9PtqRhja6dDDUlOlEUShisPQHg>
    <xme:7PIfa3LdEhSmrpIoCVqJzhEj2RK4jF1xCcrGmn0iXcmPNOvwEuHhTumdtW-Ps_OmB
    zzKAbl1fttC6yY7Hko0hETQA0UK1uqFhq4sqAfk6NsBg5LGaCSvvfiZLQ>
X-ME-Proxy-Cause: dmFkZTEedO8T67icNVMhuEB5o05z+ktltzcRoU7f+jSsAyEh+fmnziEdSC8TlIHZuqwVYN
    7q9Iua/gQ8bLKfdh5CDa10E6/ldmlpUiwFIGhXCIEkHU3F4x89a2mTDhmDUXRChBAjikWj
    ZHiVBFuOl2qH7w+mtWj5gJLvnd0+85Geg5jqCZ1lWdK8O9jzWp3sYaaj7TlS2bEbOwebV5
    EO4BIRYNM7fIm0Z10wD0DYk8RFLQcmPU+90GE+KKlUNc1qA6QgW+TOr6Bu4TkE5irZyYyf
    joFUgyVawwn4I4eDcVoNCYVr28UkuoA7XPqpoSkHiJnwRVxuk2L0Bzt1OPpUFKr5GspqSv
    iKBjtyF+EUzdtLlScA/36CSGFPhMRv2Gnk/yrmV+u20Q7AcvXq0c14oUUraE2+0TteYGAD
    L5o9x78JD0xE+kjxHiSa1lApmqBNBCa5yLMyme4GaEcwLvhFZTeIeq49FishlPrZNaxb8W
    8KinapGQ9q/ufxWR1hexvNB+kcdOwvi6NIeS2tX4bsFee4ae9q3pRPU9sWdDkmoxGwE5sW
    x9Pf2ityq3WqeYZQQiYTrSFUn5tpMUXjuAE5IURg3gEzD0tUZnImfQhVbAP+krdnA2tcZL
    4o8FNo+Bt7wJ0DONG4yp6B0YbeTyeqjS095t+WfaUyDep5NCi7BW7AeizikQ
X-ME-Proxy: <xmx:7fIfayqUrFPTUEJrqCOomO0IG5AL1ZycRk1Xk-AqsxsF9kEy621eKg>
    <xmx:7fIfay7WHq_Tzc25PHJa2aL6zn-Hx3mewbE1giy1qvAPDtNpEZ5zIw>
    <xmx:7fIfa5dhOoYiRZnOmbkvQOpjy3HMq_J0r4tYnMe-U4Qntzb5bXTJkw>
    <xmx:7fIfa36lbBLbimpOKW6PPc6aVTN1etOb_isOWVPbj2UediebLuY8vQ>
    <xmx:7fIfawt_zpCAySS9YnGbUjFuJedbhFadXSCoTgTUBBeiMYwkQndHAxjL>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 0FFDC2F8005A; Mon, 14 Dec 2026 08:45:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIX5q7MTLBKN
Date: Mon, 14 Dec 2026 14:44:55 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev, "Eric Biggers" <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
 "Ard Biesheuvel" <ardb@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 linux-crypto@vger.kernel.org
Message-Id: <79c18633-f7e7-4b6f-8ea9-1d14292ca79a@app.fastmail.com>
In-Reply-To: <sashiko-outbox-268622@kernel.org>
References: <20261214132952.11288-1-kaloz@kernel.org>
 <20261214132952.11288-4-kaloz@kernel.org> <sashiko-outbox-268622@kernel.org>
Subject: Re: [PATCH 3/4] lib/crypto: mips: Fix Octeon SHA-512 on little-endian kernels
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 14:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] lib/crypto: mips: missing Fixes trailer for Octeon SHA-512 LE
>   fix
> --
>
> commit 81482049ac1e5d083981583d26281f35382ed6cf
> Author: Imre Kaloz <kaloz@kernel.org>
>
>> lib/crypto: mips: Fix Octeon SHA-512 on little-endian kernels
>>
>> COP2 takes the SHA-512 message as big-endian 64-bit words, but the
>> message words are passed in native byte order. Convert them, as the
>> SHA-1 and SHA-256 block macros already do.
>>
>> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
>
> [Severity: Low]
> This fixes a bug in the Octeon SHA-512 block macros on little-endian
> kernels.  Should this include:
>
>   Fixes: da3cd5d7a703 ("crypto: octeon - add instruction definitions 
> for SHA1/256/512")

No Fixes tag on purpose: the Octeon SHA code is disabled on
little-endian kernels since dd2a4edb26e1, and 4/4 is what enables it
again, so no released kernel runs this path. The same holds for 2/4.


Thanks,
Imre
