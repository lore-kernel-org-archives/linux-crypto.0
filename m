Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959644;
	b=1gm89B+gSZBDgytWBav85LZRCYFpdNM2Fgko/r8YL7RUWAb7N33c0E8IUra7LhO5L04D
	 Rr3d5UUxK0N+6XKtfDiSJfGFIeBmYWXOD/wvmkAcCo7FuW4Tje0DQj4QOX9j93XEIOcWX
	 /LJMoJH0Gvx0y7yfYqIFMxnVng206rEi9HIpJWqtyn9VgqIVA/3ym3fWtq5qrEB7fVbiw
	 nzM7f6yMfVBBqkuMSz7MtC3ZU5iBoou57rqP6Ry3kNbVrjKhtQlELMSntqsY46pthZyOL
	 zKqX5hcXKzXBKGXmBZu3QHF/cck9M+p1o5swBKpy1vEGhZ7lyZrhXgwNiI9el61rZvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959644;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=w9rsW+cGh9365XeUa7nGo1KyHjgaxCWf49HuVgIOqWg=;
	b=eBH5FSwnz+sM0kMxfLEMpohkMsSg3zTMcDto/yPz7f4BW3ea8XbDqWzA0oDty2/3BVQ1
	 LyTvOmxiVwL/gHNn4bDmC8Q6nMfU/LcpWdqEwDe2sNJTHnJYvLZrG5lCQKRYmisiGBMsI
	 ERI5OeO2PVKKCYvzPHq3fPwNTWJ4g+UqICv0hDk2W/nhrVCDab80AQJJDd7uIVFczb2bV
	 0kmXqwMh80hIqNGLDveKDrAds+0SjxMmZImk7hrAh7deTewJrdUs1FHAZTrT+LymWap6u
	 pEknZz8n8E6jvAaSH5dYSVatFZ1fiDP2RT1BE3Hmz2zkh19UlIvYiCB9bja8+3tfZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT6rwqTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6163D606A33E;
	Tue, 22 Dec 2026 17:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT6rwqTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9CA1F000E7;
	Tue, 22 Dec 2026 17:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959644;
	bh=w9rsW+cGh9365XeUa7nGo1KyHjgaxCWf49HuVgIOqWg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=NT6rwqTHVv6yvbzKGuW8Vue7Q34bGJ0eOLsPvLf49kwZWed1ysiU7vdxM2qJkfZwa
	 5QDXzTGLY6gdACukpxm1rZYhHueoxoUjZEOSV3l2gTIuzmb4P4ikKxAOqXL6xO79O8
	 DERDr9An+cc8Onjvo2RkyT3ScuSMHRFL5wGeP4tjp8tMjzIgo+DnvHSk/+mKs5oH0J
	 1Pf6+iwf4bP8C8MnyC7iVQm3SmQ1wfIahPbTGofbnj80zqDkph8Xt8tWyVWWUJtmDc
	 eek5M1gFvRhF/f6Oi8v26yQug4rLp1DXQkwgw6uo4H5VnbERhaxX6hhf9ojaLamTTB
	 ascynlGFDx2pw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 329D93808236;
	Tue, 22 Dec 2026 17:14:04 +0000 (UTC)
Subject: Re: [GIT PULL] CRC updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220203104.GC9722@quark>
References: <20261220203104.GC9722@quark>
X-PR-Tracked-List-Id: <linux-crypto.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261220203104.GC9722@quark>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/crc-for-linus
X-PR-Tracked-Commit-Id: 966e6c049ab23652786b849afde92984fc90d3ae
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 64d60cca9bdd19a434abe9f44b954e86cbf5ba58
Message-Id: <179795964284.963899.13606267691748476226.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 17:14:02 +0000
To: Eric Biggers <ebiggers@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, Emanuele Rocca <emanuele.rocca@arm.com>, Lukas Beckmann <lbckmnn@mailbox.org>, Shreesh Adiga <16567adigashreesh@gmail.com>, Vedant Dave <vedantdave354@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 12:31:04 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/crc-for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/64d60cca9bdd19a434abe9f44b954e86cbf5ba58

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
