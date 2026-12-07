Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683663;
	b=CGEZPWx0vmBH6eOqypCddnuG+cnYqJWRM80HIwYUaDMbDoqbqWRGdLKSqGKsZfwU37Jq
	 o1fFXKinOjv1+BIeo4uZqBS4f99y712W1tqsFhyuZ+YsQ7cyM1PXvIcDbi/x0Q8rnph45
	 c6XNUl9PdpKxtqFbWTsn55giJ3x9Fvaq8RokRUWw/pLY3PAp0VwTA8VAU9ktJr2uqvCPh
	 /L6rHtxH9NU/IRu0E80qMEu0asGiRyiCt9VzQCQuZhJIdu/P84x7BhcfzTuHJRENyimj/
	 QkUs1MBaWjhwBAJYc4ial4NIVGjgj94TidYMs57abUGcpjRvx9VOXvh7areJ2O88ozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683663;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=rjqZtIFjipdiXCDOSMadoQePNszy/9ouW56XYbkFaks=;
	b=F64LHp2OShbUA2xAg+KBtY5aAXUMNU0V/SLxUQFv6ZXdIpnuPoYNc/zic2dv/WhRGGTb
	 BaX21LL82CU9buUnPJpRiWX/+SXcnleRHwpj4allrgE7hIYM64hv1phNGeu+TLXaQ+Qg9
	 kZwsgp1LxXoLm3Jx4UMvyeHL81TLAlSxrDBWxb8sfN/uJ1zS2QJByxXDfQDtWjC6JU8Rg
	 40zU7iN25et7YBcxONwlK6yARysD70suHhGft3RgA3R8xlyk9MNRh/tc52w0VHnko2Lz0
	 L3U0GeEhSkrqEDGobBhcGt/W7Kdut5knuqDIEySINBsbP0nIoh3DhLKYe80m4WygvwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=r9mucb0K;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63C4606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 22:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=r9mucb0K
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jjy0g6jjmzFqc8;
	Mon, 07 Dec 2026 23:47:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796683652;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rjqZtIFjipdiXCDOSMadoQePNszy/9ouW56XYbkFaks=;
	b=r9mucb0KaQOxV/1mhUyM2X7vOMcRK31IdoNplk0+7zc2LaSCpYrjfqK+FsYIl8t+BguWd1
	38u5ZGUGaWJnR7G6DZMforJ2pw3hC4A2l8pvc7J4bWpN/BgPg0w9jbT0qmnWz7HFa7m36Y
	s0PrMe9ZicwhVp2yTZUCzV+4WSRcQIfRUEoVoB/WvWVyr9U2u/g272BeevgT+TBbMx7QFu
	Q7HvoqykzbH+7S4UcVuQBmfoNmaf5oeK2/iUbG0tZiTahE/xeJ6TvCXd0W09XI6DTqQBnh
	oTCvWe7p3lqJmKMZDG0LdGDAQ1Azwj4gDg70tX9WCXWtS4HFUhsZZ/oner1+xQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <634d46a6-ec8a-4cfe-a3a2-ad9f7afa6400@mandelbit.com>
Date: Mon, 7 Dec 2026 23:47:30 +0100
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
Subject: Re: [PATCH 00/11] Migrate x86_64 AES-GCM code into library
To: Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>, "Jason A . Donenfeld"
 <Jason@zx2c4.com>, Herbert Xu <herbert@gondor.apana.org.au>, x86@kernel.org
References: <20261129200245.146503-1-ebiggers@kernel.org>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <20261129200245.146503-1-ebiggers@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jjy0g6jjmzFqc8

On 29/11/2026 21:02, Eric Biggers wrote:
> This series is targeting libcrypto-next.  It can also be retrieved from:
> 
>      git fetch https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git aes-gcm-x86-v1
> 
> This series migrates the x86_64 optimized AES-GCM code into lib/crypto/,
> fully optimizing the AES-GCM library functions on x86_64.
> 
> (As usual, it also fixes the longstanding issue where the
> architecture-optimized code was disabled by default.  The library always
> enables optimizations, as long as the algorithm is enabled at all.)
> 
> It's divided into several parts:
> 
> - Patches 1-2 fix a couple existing bugs.
> 
> - Patches 3-4 add architecture hooks for one-shot AES-GCM and add a
>    linear fast path to AES-GCM.  These are needed for parity with the
>    existing short message optimizations used in aesni-intel_glue.c.
> 
> - Patches 5-7 replace the existing, not very well optimized GHASH and
>    POLYVAL library code with new highly optimized code.  It's roughly
>    based on the GHASH code in the three AES-GCM assembly files, and like
>    the AES-GCM code there are three versions for different CPU feature
>    sets: pclmul, vpclmul+avx2, and vpclmul+avx512.
> 
>    This was a prerequisite for migrating the AES-GCM code (since the
>    AES-GCM library uses the GHASH library, including its key format).
>    But I've gone a bit further and unified the GHASH and POLYVAL code as
>    well, with the same assembly macros generating support for both.
>    GHASH and POLYVAL are nearly identical, so this makes a lot of sense.
> 
> - Patches 8-10 migrate the x86_64 optimized AES-GCM code into the
>    library, one patch per assembly file.
> 
> - Patch 11 deletes the aesni-intel module (which no longer has any
>    functionality left in it) and keeps CRYPTO_AES_NI_INTEL only as a
>    transitional symbol that causes AES-XTS support to be selected.
> 
> On long lengths, the KUnit benchmarks of the crypto library code on AMD
> Ryzen 9 9950X (Zen 5) show the following performance improvements:
> 
>      GHASH:    1928 MB/s => 39348 MB/s
>      POLYVAL: 10689 MB/s => 39020 MB/s
>      AES-GCM:  1747 MB/s => 26937 MB/s
> 
> Patches 5-10 contain more library benchmark results.
> 
> AES-GCM crypto_aead performance did not significantly change (except for
> very long associated data lengths without VAES, which got much faster).
> HCTR2 crypto_skcipher performance got faster due to the POLYVAL speedup.
> 
> AI disclosure: AI coding tools were used to help write, revise, and
> review this patchset.  But as usual it went through a lot of iterations,
> with extensive manual review and editing (and prompting) to get things
> the way I wanted.
> 
> Eric Biggers (11):
>    crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths
>    lib/crypto: gf128hash: Link libgf128hash before libaes
>    lib/crypto: aes-gcm: Add one-shot AES-GCM arch hooks
>    crypto: aes - Add linear fast path for AES-GCM
>    lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with PCLMULQDQ
>      and AVX
>    lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with VPCLMULQDQ
>      and AVX2
>    lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with VPCLMULQDQ
>      and AVX512
>    lib/crypto: x86/aes-gcm: Migrate AES-NI optimized code into library
>    lib/crypto: x86/aes-gcm: Migrate VAES+AVX2 optimized code into library
>    lib/crypto: x86/aes-gcm: Migrate VAES+AVX512 optimized code into
>      library
>    crypto: x86/aesni-intel - Remove empty module
> 

Tested-by: Antonio Quartulli <antonio@mandelbit.com>


-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

