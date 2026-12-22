Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959639;
	b=Nl76mJA3TcuS0PvLHqkge2zuhRp3bGf08HeEKV0+XLQ3fwNPIfPTWdIpdXrDcWi2DDkt
	 rfVB/nK3tywzUZk0X4GXqxcXmECp4EWhVfglXSlTUqPOk1X9CGVWwOO+sz1xqUEIHJ345
	 43BqOqMpEnMrDZDyC/zt2P4GW1qGJnsAa/l4MwWgleB7ERKtjBx2wsCwbQLDFQBGzWLl4
	 eVsLkkAmzsDCtYmHCkxouw7ob2fBjPH2zdopFpPa9jLTEENDeZnUpls3MQG5D2ADXA1Hu
	 320D/0oWkEMcsQ4nHj/z66D79EhKIRczDbTWgfUzWcbG+F5vzeqWidp0as0bitfPvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959639;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=v+FD7IShx98GXgqvhJnltavng/hAcvGj8nuG1VCsV/M=;
	b=f0TeeQ4voV6ss3qmWpvsoG04aZjk+gl5nuqLzKe1GKHI4NAHH0bO0Jh6Xc10q/Wg7n1b
	 VEgqwCIlzgt92eXeb9Rf8hZwhHJvOVQ4oVZ0dpph9RP+mkBWvYlc5nQSJUnGA6aBI5yeP
	 p+unNn5yV3SxNw0idLcMmqjgBIVb6PI4S5vySLdVcZnTmXFycq5oU0RZSHTdOBD5AucH9
	 FJ8HOkKZAdz5G+0U2WpiC0tipT9TDAlk60BjxtTWjIT6jgSb1FvJpjlatL8+kNbobXBLH
	 bREgFoQhT124rmolozkJv6PuI/LJkeVJuA6ymkyD+9GmvxpZSJFlgp8lnHwCFDugNlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbHvaHEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A88606A31A;
	Tue, 22 Dec 2026 17:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbHvaHEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F47D1F000DA;
	Tue, 22 Dec 2026 17:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959639;
	bh=v+FD7IShx98GXgqvhJnltavng/hAcvGj8nuG1VCsV/M=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YbHvaHEFjqSnV4nSuyUYR7mcs+DWu3JVhcJQwE/3WCZsgxGNgl134CD5WYvXfVnOg
	 spnscJX0sgOdRCSa866567I0WkeTNZPAko7p29uU8SbvfS/XliM46miuWsMeiluOed
	 zc89QeXTSQAUCn+0fdOC3H0VL7FXWtFUWtMkV1ETxyCmwMI/xCjuAjjFfaLLmrI+ZD
	 GJY3vbwd8fERogbnmALef9xu1l5HGSw/A59nvJft2UYC2OwHmt3sKqwcW/As/Id4qk
	 EU0adOKIFSZQrlN4gikTDLcTnHY5pPxEbSWnV6o+SPD+6unlTfI3MlY0plNYoVXV0D
	 3XPHuDR8/hi0A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32E583808236;
	Tue, 22 Dec 2026 17:13:59 +0000 (UTC)
Subject: Re: [GIT PULL] Crypto library updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220202750.GA9722@quark>
References: <20261220202750.GA9722@quark>
X-PR-Tracked-List-Id: <linux-crypto.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261220202750.GA9722@quark>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-updates-for-linus
X-PR-Tracked-Commit-Id: 124e3c7c4e4cc24c88eaa139f75024000c4cc910
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 6f26b078dca25d94b99652d75b4acde054ef1a41
Message-Id: <179795963788.963899.8652965754647484771.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 17:13:57 +0000
To: Eric Biggers <ebiggers@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, Herbert Xu <herbert@gondor.apana.org.au>, Antonio Quartulli <antonio@mandelbit.com>, Etienne Cordonnier <ecordonnier@snap.com>, Imre Kaloz <kaloz@kernel.org>, Lukas Beckmann <lbckmnn@mailbox.org>, Martin Willi <martin@strongswan.org>, Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>, Thomas Huth <thuth@redhat.com>, Tzu-Ching Yang <shingekinocore@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 12:27:50 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-updates-for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/6f26b078dca25d94b99652d75b4acde054ef1a41

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
