Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529368;
	b=t8bRI0m8pnRUfAX+y+LXjtBUu84rZSh7iBQdFK2z3wLYjW50cHYmVxwdECXgMvKIuTma
	 ghrJyYZIGeplzF6huz8/fEcILjK+48rh3/Ic0EJpJi6R03BHssKGnSe9bUDpEfUkG7i+e
	 TrSps+8B2sLCGUtlWSQuYoY12o8XJTU/MMTTiHXmvCuMXw9Sxm54tFNCfYVIyPPWL8lvv
	 OxKtLyOlZL1erBOBy5vtB9CjNEeNgF9h0HxJXSgWjwKEow6c2pEG1AHgff7bq1QirKb4h
	 dnRdPttMlzYXdOqHFDGNT5K0pXKgBQCDD/g/oHAfnDPZ+kupeY9iTkKe68wP4DomyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529368;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+3r9guOVs8HeqzTGYcDuZeONlpKDejed+/kRo8lui7s=;
	b=gS0Uz3ccgXxUhmEKU8rUISIRikTA3D6XfquJhKofNIb4yuuv4VXTuPwLqDCIR6V8JQws
	 a7AxLflZIM7ZEyXrzpBvJGibTTVEnJ6qfvljLW6myLH4Hb/pvMWy1VFfD7USL1FLoC38U
	 Ajfq7mtBuU04uffrYfyYH7+L8hbST6qcUpgrkE/RsKKcTcOI4v1FQhaiGXfeICtrrogCg
	 OhPyybzuMZky/pJn5t/zJfpEwYNStGbqWBvjN+pphKmkzI/Zwregpz7VEH6kFO6A38iuA
	 84c38OaQOP3voAlqrMAc7yKeEaFioIy3IbqxFAVbZjFFjKsqsj4+KhmvYdsfA/8W0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8BzsWcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC26606A31D;
	Thu, 17 Dec 2026 17:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8BzsWcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8971F000D9;
	Thu, 17 Dec 2026 17:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529368;
	bh=+3r9guOVs8HeqzTGYcDuZeONlpKDejed+/kRo8lui7s=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=l8BzsWcq5q0e9ppiMyRq2YsduEUyrytc/P0ERikLPz+e5E7GQ5JuPjdVPWOSQYppI
	 b1apEjPhNXr7guTvmi9QbaoTVtc7Tihm4GPeN6bZ6LPi9dYYxOmEb0AfICG7HD1l6b
	 Sx1hgs1U1CMHPCa1pBTPFG/8WJAfreMbHR/9M2+bFtQ+KdYahnPeQZ7OiRmseYQKC2
	 DodYgW+3k5dLeMVOHrJfhbORawnxGFfSqHj+OJjD8d1COzGmf19Uf7CAh+CgkSZIGc
	 4s7sZyHTAhzF888Q+vmzNQpRAaF342WIR0QxZLDV7ONRAJh0wUFVQCLXXMFZBtOX+a
	 a6SvnJkDtUKRA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BC0380823D;
	Thu, 17 Dec 2026 17:42:48 +0000 (UTC)
Subject: Re: [GIT PULL] Crypto Fixes for 7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayPD6Wba0ZHhvjri@gondor.apana.org.au>
References: <ayPD6Wba0ZHhvjri@gondor.apana.org.au>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayPD6Wba0ZHhvjri@gondor.apana.org.au>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/herbert/crypto-2.6 tags/v7.4-p3
X-PR-Tracked-Commit-Id: 703737c39ee5d84dd9ba67d3f617bed948be2d1f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3de5e45421a28e333bb58c3e9fb7ee76f9240103
Message-Id: <179752936687.588269.6644017188806960710.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 17:42:46 +0000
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

The pull request you sent on Thu, 17 Dec 2026 19:13:45 +0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/herbert/crypto-2.6 tags/v7.4-p3

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3de5e45421a28e333bb58c3e9fb7ee76f9240103

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
