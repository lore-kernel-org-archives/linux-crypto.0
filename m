Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555462;
	b=dMG3Q5y4O5bel1wnz3D4wxMZmZiDE649DbKCgA6ReIACEy7z9SsEqtwbZL/lH6NS/0D6
	 84r042sFbCpFFgdiB/wEUYImx0kG+O4S0RwP6s0C3pxMM3ss36vTJLny9nTNA78YfyID8
	 iODQVOEQx7ptYpCeLTzN/zBUTID7VSmEAt74dC8qbBjBJF0FQQOMDO/wvWrcXUg52e5/n
	 DqxYimv3Ad5FzZqlstyR5B1l5TbZHVRo6WywJYXCY6ekZRToYloro83YrN7gvL3p3TfNZ
	 kVtHz12BwBGoY037orWFkoQkHU3ZbJ10sjfpqtXcVd/Azb/IG4eUdZXi8f3ytLjUukA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555462;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RBg/jD5MZCW6odOAz+fxM1mkHgfdqxsWpwtNjIGto50=;
	b=GJsv0MrCQjOLC0H5xmrOioMysTGyVrDLDdJKU/Yx7hxumXYwbVoxFl0fMrAK/jmDKuFb
	 jWfi3TK30U/l3sEwjhRIBIPyrsk1QN9QlqhNWC1EU2wXOzqN+bGfcwcvcV37uV2CTTSnB
	 VLuG0nRH1UUoCQnGs/c4zyPShqUeu92vgbh3aLjjDAWOcCvBXyXwbgWjkPRwFkAll4t/0
	 Aze4OMxPaMbZiZl08UHoxgMfi/eEr3iZtrZV0Qmmsxc+dbL1iseY95rPoMs+x8gbsxZ8D
	 rFj1xcElgmlNAyi8t0Xm/cd16DuEzvPwVVCz96jL0LsBu3nz+Mjr0cle558yLiebqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMj8Of1y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7BB7B606A31D;
	Fri, 18 Dec 2026 00:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMj8Of1y
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 83BA01F000D9;
	Fri, 18 Dec 2026 00:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555462;
	bh=RBg/jD5MZCW6odOAz+fxM1mkHgfdqxsWpwtNjIGto50=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PMj8Of1yxrcWmDM6MEncXw0MkAf9xLyuEl2TonhCjp/styQXfPNJbF/lPNDBaU6BR
	 WdggFpovrYThtkYDkRirMflDCTMV/C0DgdTMPfr2/pTtPYlhxmje7LwqdJy/asVKys
	 w5NN02ZVyju01lPrUYEGJGRE9jK45YKYx+NBdtIIC7xVbs3LS+qhYf6HU6B49i55et
	 VD5APTzNeh7aaLbfDch7Aw0E1PKDUjdjSlhl/hMvfziK2Tl4TIWffMctA0gSv6Zsa9
	 lau9n/TgYxe1v2VErF66zWCxilvxRmO4CAJ+5oI0Uy0Qz24AMeR8jYD5e8rAE3OJ6+
	 E0yh/aBjMyX3g==
Date: Fri, 18 Dec 2026 02:57:38 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
Message-ID: <aySFAiD6byH5-1Zs@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:50:28AM +0200, Jarkko Sakkinen wrote:
> ...

Mind the few minor Sashiko issues, I think this is the first version I
can fully stand behind.

And it also pushes forward lockdown-hibernate progress.

Br, Jarkko
