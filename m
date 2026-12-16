Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444970;
	b=iJs9y+AER0LvM/98v1HeuewD4t0f2zeCNqWje1mb5q2BqmuqjdyRTfXAvZ8k7Uk5ILT8
	 wvsgtXeNUbLzETQwL14t3x8SEH/9+99IYD4cxufwqUBHA8dd9qz80hqDkM1QXts0Vi8OI
	 HfjUJ2Re8Ezyha1osUMruJuC2he1F7wo+AA2pLi5LDRMTeEg39Nl+X3KvYW3n84m+x36E
	 R3eyXjjhKFiRvt+edvNbUUPOb78aHLQjSWP9I/6yJeqQBhqJSOsvP6dYxDkIO4WnEyCdq
	 kXymdMBIfvbhU3GbCl2S8tM5CwU//Cosc+55gZQofQ9JYjR1TJ1wyBGQkNd2oPGSRTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444970;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=aplq8MCAxRhe9ZUuUc6fZawZrVZoxhvHTF5Dl60wX5U=;
	b=NiqV3eigNUR7MBUXAoBSSSKK6fhMq1A8Lkn6HZDxymFURMzoDNHTNi9bd3OBCnXEC9ie
	 hQnSmK/RmEsY3jDhFUvDQsECFoJwHH3ESUy2pgLPkyb8ExEjqNH9la5tBD8t+3nb8+kly
	 oMHQ62LWnFCOuuxvoYKmWYXSw5biHaddHkHUhmdLSpUWmhSJofqbYJ6RcpyCcoxWr/yHR
	 yLluof+PPUrg2OBmBsv8s6kw10PTLQhpfDFEiWu+6DfsrZDD9Y8VJYp3/tmMbJWF/ZTCI
	 umMcZQ28V4PsLkxnyPOiJdK3l3cWh2WN0k/bm5pu98kaYpbkYUmI9UypGVChHaNaGBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Z0cGpmIF;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2471606A339;
	Wed, 16 Dec 2026 18:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2471606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Z0cGpmIF
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jqMYK6RMDzKqW7;
	Wed, 16 Dec 2026 19:16:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797444966;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aplq8MCAxRhe9ZUuUc6fZawZrVZoxhvHTF5Dl60wX5U=;
	b=Z0cGpmIFL7u0XevLdiFhrhU2c1PFsENgxdN3FaQbwX/85JdKwjBWVZiOO+ZMPLPvGL+cw4
	/YXjfFp5L3dbjhEeGiovc7ql8Pw6NYrXM+tuwFq3Re/EnNoq32or3HaQueAGUWkeWbs4wv
	ObeGh2CGkh/83wTdlUJxHacCqPcjrnXEze9PQDEyvrXSsljfvCI9Qwgp/yVgGLL47ckg9Y
	dT/pjkAqP62F+i+cdEC4VvPUkP97QI1K5n7LEfbfX7JgS3HLVkpqsHafi1tYSVTumTC7mM
	dBSEAAoQJeuawz/bCJC32rq8rY8Lo1Hu8pz+Czn4JxDn2gtDoQd8nBKWPtACnw==
Date: Wed, 16 Dec 2026 19:15:59 +0100
From: Lukas Beckmann <lbckmnn@mailbox.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org
Subject: Re: [PATCH] lib/crc: x86: Yield kernel-mode FPU section occasionally
Message-ID: <ayLVXy4yWkw3-I8y@lukas-arch>
References: <20261215064944.567323-1-ebiggers@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215064944.567323-1-ebiggers@kernel.org>
X-MBO-RS-ID: 6975c1e088e26102101
X-MBO-RS-META: gsqhupagp55qksdk86pi8a8u8pm1mf9i

On Mon, Dec 14, 2026 at 10:49:44PM -0800, Eric Biggers wrote:
> Since x86 kernel-mode FPU sections are non-preemptible (and also disable
> softirqs), limit kernel-mode FPU sections in the CRC library to 32 KiB.
> 
> The choice of 32 KiB stays under 20 μs (the target requested at
> https://lore.kernel.org/r/ax-nJgz1ks7sE82U@lukas-arch/) as long as
> throughput is at least ~1.6 GB/s, which for CRCs is quite conservative.
> 
> Modern x86 CPUs achieve at least ~4 bytes per cycle, now reaching up to
> ~15 bytes per cycle with 512-bit VPCLMULQDQ.  Based on published
> instruction timings, the worst cases are old CPUs such as Intel
> Silvermont, Westmere, Sandy Bridge, and Ivy Bridge, and AMD Bulldozer,
> Piledriver, and Steamroller, which are limited to roughly 0.8-1.1 bytes
> per cycle for PCLMULQDQ-based CRCs.  Even on those CPUs at low clock
> speeds, 32 KiB should stay near or only modestly above the 20 μs target.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

Hey Eric, 

Just fyi, I ran the CRC tests and benchmarks similar to how I did for
the SHA2 patches on the Atom x7425E (running at 2 GHz).
There seems to be a bit more run-to-run noise.

Median of 9 runs, in MB/s

len = 256
              before   after  change
crc32_le        8687    8508   -2.1%
crc32c          5320    5320   +0.0%
crc_t10dif      8075    7873   -2.5%
crc64_be        8171    7949   -2.7%
crc64_nvme      8894    8730   -1.8%

len = 4096
              before   after  change
crc32_le       15483   15447   -0.2%
crc32c         14640   14559   -0.6%
crc_t10dif     15182   15139   -0.3%
crc64_be       15084   15181   +0.6%
crc64_nvme     15461   15448   -0.1%


len = 1048576
              before   after  change
crc32_le       15901   15750   -0.9%
crc32c         14467   14221   -1.7%
crc_t10dif     15860   15681   -1.1%
crc64_be       15801   15656   -0.9%
crc64_nvme     15877   15746   -0.8%

FPU sections are all well under the 20 µs target.

Tested-by: Lukas Beckmann <lbckmnn@mailbox.org>
Reviewed-by: Lukas Beckmann <lbckmnn@mailbox.org>

if you want them :)

Thanks 
Lukas

