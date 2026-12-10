Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862827;
	b=XjCQw5uTwaQhpWZtjm034ODvK2SNlhHQ11SVmz8glrsAoMQ//aqOgCNmeU7gUPJfkvHu
	 830i0f7lHfRt2rH+7G5ywwn2J5jme9v2CVeilkRFnPVWiOuBZOymtVTwJ9P4rpTs9/Gbs
	 hG4WTr0GLsZaLPj2/c8qRl1rVYUI7OPuqzY0R1IBecZXyA5tCad6Ms0yb959y2QDufiUo
	 MY58+cehIXWqvYJnYqf2CrdHXb4Spp26oRSmRfKoBTXRFNjpbSoZP2CMEhqnRTp+cImtA
	 fOSiKquocfLLhhI5L/II1uZ3MK5nlnfEP6Knwc2c455EZ9NK1tVd4x1CHhy5o/bi5Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862827;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=fHZ8uVt7BMwn17Bmt2RgvuJwj3ROEzALTyyN7gsEI0I=;
	b=DZVLPbQ96fX9K1/PcFfZ/kg+mJKTQ+y3i12q1R0ILCHPvLkCbGru4vo37PFbCRTJ3tbt
	 NWe28aTbifPD6ChreO9bOhJqArADFIUBuxV1zST/5SJwWBYVkKKsXtTVYr8Zk+hode9U8
	 w1lJM04O9EQkKefPAeOPZwU6YjbAYKQ6Kv1Dp0JMjjGjyveDp2uQGaJslckOpHg+l4IZu
	 CDkFwWfuhSCkCY0fPo/iIVqgkAEbt4VU/Nsy7BYBQGcKjM1GiRo52ShJko27NCC0uVK2I
	 QcN65nGzevbPznMpC/22LPQHoLgC6BTYWVfNTcDXpzCoelx04KKgl4MHYk+zUBvZdVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KooZqyRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0CD606A31D;
	Thu, 10 Dec 2026 00:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KooZqyRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB2F1F00A04;
	Thu, 10 Dec 2026 00:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862827;
	bh=fHZ8uVt7BMwn17Bmt2RgvuJwj3ROEzALTyyN7gsEI0I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=KooZqyRxtA7Tlhl0pcQAabNfXFQWSoR3MLypGKdGyN7Mz/I58d8LnslFXuy6tXa5q
	 dLHXeV9P41pObE8xsEwndwIwBKh7Gd8SdeJa6KNJMLTiPJkwjrSbpop4+eI5YD2PrV
	 l2MNRH0Ap0pfmF9de3gvmbOoJ18dmEEQtbt5SqmDrU/XNE6xY5+23svVRqnG+1Pm41
	 +MgCJQS2qXcJwCGOOxxgl6ocQKZfK93y9rwcVvkQT7yrF7lA59Ej3b8TU80AqMsWWW
	 NtAw8b5fTep0kTpi22QdLW8s+pl3SV+FeObW0SMCfWNg3u/BJqSByUB0H88zOg1yrD
	 el0UOfWP48wLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D531E380AA52;
	Thu, 10 Dec 2026 00:33:46 +0000 (UTC)
Subject: Re: [GIT PULL] Crypto library fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261209223013.GA2029@quark>
References: <20261209223013.GA2029@quark>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261209223013.GA2029@quark>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-fixes-for-linus
X-PR-Tracked-Commit-Id: bfe0952fd05673193cf5fafab8c2e2c5899b9d69
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c19bf10219fda08c9dcaa8aea6a9d324e2348789
Message-Id: <179686282623.2720135.823172801992202252.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 00:33:46 +0000
To: Eric Biggers <ebiggers@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, Herbert Xu <herbert@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 9 Dec 2026 14:30:13 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-fixes-for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c19bf10219fda08c9dcaa8aea6a9d324e2348789

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
