Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862827;
	b=XXBypb2ITHfJJycSCPkddqifcToxk2RN4v5QfQbgwgzhjqsvvTXwO70wpqqCE3pifI1j
	 uCw+o3QTnlgICfW+K1cjnrGI41QYAdbH2s02snxt4T8hNJZ8YMqVL4vBLrCFLegjmJ2G7
	 i1idSJECJWi9gJinUuHU0GZWb3nQShh/MzvzXPe88wmRE47RLpaT05ziI91GAMaKt+RJU
	 H+CnqIHmaPFWRW4l0oALrxmjg1hEG/UWwHrI41/teSSYH1FR3VcQ6c/YhZoyHOg34TXUO
	 fEQs96VdDNdQut3zXJghwDyc28jWI//UtYkICZD7wJBc8Hilhuxg5+KhKh+IhYAv9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862827;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=fHZ8uVt7BMwn17Bmt2RgvuJwj3ROEzALTyyN7gsEI0I=;
	b=ReZVdfCMn2T2nXk5Ns1mYNL44NiXcKKzzPZOXdHY3Hd9/FkVR616j9pmZwbJqSk+u36k
	 LYhgaO1fGfQuKm+GGHcWAtNNwpKqgDz+tVrptd9CtQJuNOaE1XttnPa6M3tccPUfNuio3
	 aov1w4dPH7KvZ/hm7LXItPzpH54bj4n+LwFKtXHgHjGxDzD12PJ1b0VkX2grRpU8Zgmlp
	 MUWMGBfjRrPsriFArS+Ad2PtIb+p5dQNXCJ3eYLQeMeVuy9B2oUWud6mwv/BVotylsld0
	 UfTobqunKG/vRobrqfg7GRWqikoUZS60wcy1j4OKCNMn/eBU1Cq/5tWB1GSpEC2MGDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnZwkKlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC72606A31A;
	Thu, 10 Dec 2026 00:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnZwkKlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1571F00936;
	Thu, 10 Dec 2026 00:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862827;
	bh=fHZ8uVt7BMwn17Bmt2RgvuJwj3ROEzALTyyN7gsEI0I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=VnZwkKlSOQOFRPc89E/VJR4xZr56Ce1o3bZlCXGYH61OIf7fnktdxFhdPhV6Ptg4i
	 JkUFfzy0G2w5pBH89Kn9FQGf13CBjGcvXhIJezmEPgLoppd9Oyjshz7wcx4tlvxJEm
	 aatHRiMT55Dj3SvRzA8nTOAM5WWh6hsHdsutjxKScT21yy7T/wbpaOUSt8v8NA6vHn
	 8kNc5mKoff06sYzyHF4TzCbgGV/+MeTnRZZPcbeY18lesPNfeJbflLJ0DaKU2yO+Xa
	 lOakLu+iz5flugJpZ/QMkoF35O0TKdhAAvTLD1ICbhXA20iZxL4ub+6/UwYOA5Eo32
	 Bi4gGJek7AR0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D6358380AA5D;
	Thu, 10 Dec 2026 00:33:46 +0000 (UTC)
Subject: Re: [GIT PULL] Crypto library fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261209223013.GA2029@quark>
References: <20261209223013.GA2029@quark>
X-PR-Tracked-List-Id: <linux-crypto.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261209223013.GA2029@quark>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-fixes-for-linus
X-PR-Tracked-Commit-Id: bfe0952fd05673193cf5fafab8c2e2c5899b9d69
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c19bf10219fda08c9dcaa8aea6a9d324e2348789
Message-Id: <179686282540.2721114.16074344676923317153.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 00:33:45 +0000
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
