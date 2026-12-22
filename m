Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959642;
	b=Pr+DldXj44Q32CjYqWj17++Zhv6wNhcGvnKiE/oq1kBL3FAxLNZUGSuC6NAsjyTvrmSU
	 qV1w8TzdOIB1n3jt5JtrXXiDqyJUZZPh0UoW/hJ6R6VLxKcUCIlU6XeHopwZ1WbzXz0MV
	 /fkJZE3aSts+H/Kbj6JSjonl15zVhqaHY24yu9n8n/PJ8OmkCP3YXC2HNZOBcqSLHayj3
	 T60Rh0vEmN7TdHYS5cccdKYEhhVPf+7Pv+MEv4kbF7eig5h8ftbJR9fhsbAsuaSmDXCR7
	 wlcSeHxUWVyKtz4np9GSpX6dgp+ypU+glcfZtXSEOSHRwkKFwBB5YSG1xInrAwmUjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959642;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=0s404bkqTSgztLALZ+MnRSDRlbrIkBYhtQ+bESNa3qA=;
	b=ivIfiYi5vHMO9bBCZaFAcKNlZhTCXxYzCz/pLcxEzIxj20DklxOcWcJKIh2xO7sau4rF
	 oyCU+MEfhRD6jmdhPqu5mqb27YvEzaVS/Zqdp7au9H8hr8nD+eVldepWlR84EgffNgK4b
	 +S73lALpUaRdskKBTSk2Rc2MXdbtl/DK1jEQNUCrsHe/gO2pamszGWwKj0kCltIZJ1QBy
	 hiLam3VdNzEPa84xSnz1uWaz4nG2UaNyLJnivys73dd7nXWDKu0UVvZoK+r7Baom6CDOw
	 Mt3v0PEMdXFMOThdOndGcWZYvbgtlSFvyeNTPgBsrlfq3V5izn35g1CHmRptH/g/E+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1N8Gm+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FE2606A337;
	Tue, 22 Dec 2026 17:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1N8Gm+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5AF1F000DA;
	Tue, 22 Dec 2026 17:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959641;
	bh=0s404bkqTSgztLALZ+MnRSDRlbrIkBYhtQ+bESNa3qA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=G1N8Gm+8LQonO7MWVNuM1UBAdoJpIdGBDZuD4XD8SmRM+Q3p6mKV9YtZ37Ah9MxnE
	 AddthpMPEDFo3DlOr/XKi9Xj7O1aVR4tLTWo2BwsFP1ohmGJZXlKyKFYOQl/0afzI0
	 KAI1QiE2jsLqTzon9kufzuy72fYlN8lUnXCktqX+lwX+6cccRtKcMJSiFLGeZdnmks
	 bWQFZWQr+1jT4QtBXek2IR/5yVSsMRLctzVCgt0D2p0mIH16ylNXcXJyu7oICprZ+x
	 xh+JPaFc0/MTe2ViBk5bWS9TprE8kC9tyzAmSvXBSunfb/oRjtbRbGwSomPFd/eRLG
	 AuRxkBbSrI8ug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAF63808236;
	Tue, 22 Dec 2026 17:14:01 +0000 (UTC)
Subject: Re: [GIT PULL] Crypto library tests for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220202928.GB9722@quark>
References: <20261220202928.GB9722@quark>
X-PR-Tracked-List-Id: <linux-crypto.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261220202928.GB9722@quark>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-tests-for-linus
X-PR-Tracked-Commit-Id: 048d80634195597b6cb42f79a20bfe2c02853252
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: af12943a7f39e72cd181cf233df4783421cabc6d
Message-Id: <179795964036.963899.11646783496644249638.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 17:14:00 +0000
To: Eric Biggers <ebiggers@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, Herbert Xu <herbert@gondor.apana.org.au>, Antonio Quartulli <antonio@mandelbit.com>, HexCodeYT <pawan@hexcode.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 12:29:28 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-tests-for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/af12943a7f39e72cd181cf233df4783421cabc6d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
