Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959646;
	b=BBsn5XgMCNGUQNTFOGLllVpvnlhVwfY3mLm0xrES7tvGC/57rDZkdGRKFvHSaaSRIcP+
	 IVMc0rTZUjPOuUM1hGhUnS26/Rik0mw2SaPbwIhp/0qtEchsV1NaYaSotyBHEwqJ37AnD
	 u2Jz7FpP/uJNBXDbWrngjJgSpr4ieaW540icUm3NIEP/YK/dRQOAtwUobmq3u36C6Mjst
	 XWMPP3/IwbmuT7IB9KzRT83g/Wj3WdkBmKy1HrNPP6tLXxZALqf1a+I3Lo/JC6bQljcJs
	 ytr1Af/wTFu1hJNeH636L6sePhFh6AwBPnvl5W8K7xpLfPsW0QZUa7Ijq9KuF8tHUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959646;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=a4nw/drZK8Jm8mt31B+N7K4twtRmxe5IaQzDnc8Je1s=;
	b=gvdsZGYF8G1atPltURYnC4IIgaiP6I5tcy2MDFDFaUGVpPBzo4UkOcEmtTydwbZYFwrW
	 8WudXjIGk18JsilvY+4o/sJPI3ewJInbnFoRw3rDqSM1IrekpCz28JXTaHyfbk4PgdBG0
	 7OJnlMT93p7/9dtaDd3edKfZBRx9RgiFE3Nw13MY0KV2KRn8PYT3Q4HrEkWenMkTlLp/8
	 i1bssxeXglJ9nox01TyTShF154fyFgBb1JKDnz4V9Infws81DsxnXcLXpGCaHPmibXzTN
	 GPknp29kf34DQ8TDlLM2Sc87vyksEl2N7qmL6I/FRLbp/yqmcMR7LeU3me4b8vWCfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+AWyePg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9871606A68A;
	Tue, 22 Dec 2026 17:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+AWyePg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49A11F000D9;
	Tue, 22 Dec 2026 17:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959646;
	bh=a4nw/drZK8Jm8mt31B+N7K4twtRmxe5IaQzDnc8Je1s=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=R+AWyePgyZW4F1rO3wceh02fEq5j0Q89FnyL1TfWmOyAdykWsIEZJr4O14bQiFw9n
	 lWzufw+GbndzuM93Kwwf12iflzK0HZvCmvlYvSNa7r+pl3ZeOJhfrbg0IzjWx4clc5
	 nxegx/wzYvU4ja66FlcfyOwdHXreEfvW9unfuE37wE3Hs7HlORSZiaCceEQB0jH1y4
	 OToz7lpMlKqkxrH142XUEDYVgVK4jD/mMODLV+5WV0nSZ4Gn9PCmmwzltbsIIJYDKt
	 kI9pOalCsRoxvSB6jAJc3u1sp+L0hEdMa9gt8obW7Kb+uAwS7iLtKVP1BkCHghi4mD
	 iKOYr4xPfxwLg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAD53808236;
	Tue, 22 Dec 2026 17:14:06 +0000 (UTC)
Subject: Re: [GIT PULL] Crypto Update for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayiEUs9V4ZRYrk7M@gondor.apana.org.au>
References: <ayiEUs9V4ZRYrk7M@gondor.apana.org.au>
X-PR-Tracked-List-Id: <linux-crypto.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayiEUs9V4ZRYrk7M@gondor.apana.org.au>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/herbert/crypto-2.6 tags/v7.5-p1
X-PR-Tracked-Commit-Id: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 72b3a0e6557f818be7b3c23b27c6e65cb9b501c4
Message-Id: <179795964535.963899.3141275207382648932.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 17:14:05 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, "David S. Miller" <davem@davemloft.net>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Crypto Mailing List <linux-crypto@vger.kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 09:43:46 +0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/herbert/crypto-2.6 tags/v7.5-p1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/72b3a0e6557f818be7b3c23b27c6e65cb9b501c4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
