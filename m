Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729897;
	b=vMe6FhjQk02s4kx8whfG5GGZ0a+BQcvb8U/9XzAv0gwai5+nsDVXRO8jgaWt42i3YBO1
	 1clx6oO9ai/ojsKnlq5DbRWHdMPcv1hZKPS3y4LJ+NjMWNFuoELU6+YzL55ZW75NmXKvf
	 xjnBjtR/7P+UKFDk+h9is3/3+Ze43DJrv3sU+8wRT/WXbo4ZFOY4jj68dwDjvFq3i8K97
	 IVQKHLujqNkIOEbm3k+h2F+7uE5Xk8SnZGzckx1Y7I94MKUQY5lcyh2NP/Wsec4O+gZIp
	 7o2rid821d5YlKf4yUWWCDbs/DGVmwgITS7qIUTv/dGsAU1awddnKRt+xnlcz88WS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e+FipscRZ773upNxA5yf+6h4z8cWS0G3XXhTPX++F4A=;
	b=udwUT0Vj7VeVxd18/oEBmhWusVLSOpfVmhCP7U0wKNxUCyLNMjP8NIWORDa2ftjADyiZ
	 lXQAXfckQHBioSIkEZhCCdllsMH56rlqMu84S1tCKUSiYMqucTq4diR26QDw2q1c9xfF4
	 Y5cJrJj+2O8KcZlZU1EDUUJagaM4I6uOF81eE+Jis26mh07bGsYaFaX+GYHrERPy06qCp
	 1d5GYDQkiUItFFcFhmqK5p3pZl8J4P3rAkgBGme1skifQV8xcf1llD1RTxpnGyRZ0Z73C
	 PX9i0OIR5ZIS9B1O+Z7uXByXHtV6AfSN2wgrZ7iitfKQuRVYV2YbMN4NgvsR9Y6RPNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8TzwrfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EF0606A32F;
	Sun, 20 Dec 2026 01:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8TzwrfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978AB1F000D9;
	Sun, 20 Dec 2026 01:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729896;
	bh=e+FipscRZ773upNxA5yf+6h4z8cWS0G3XXhTPX++F4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d8TzwrfCb9NCWvtSeqLH/nhaQOZNnch9ZbwLt3ysiF465A8h/QqaVdMlzQtemvHBh
	 GH89LsFgmMEs/m4M1J/FY7/+6M0gLzlEnKLq4EnaHJRrnyS9Rooad02voFTlIpfI2b
	 G5UPaIfvJqdxj0LTYP5dVLHRFitgteojYevjK6dxfuQiT8L6pagX7rg0j0AJfsiBYV
	 ofdzlg36fPthvhuTQi0efHhjz1gsf7jsGJx76xdjBexLPowhoqqJnrbbCiMD0BBTsw
	 c9xtI5awzIN8Ky4nBJo0iep1HRJFWJCFd9pn/xWjx6UujkgMdW4o8fXD+FV7UhceW2
	 vHmZHAJetUgog==
Message-ID: <sashiko-outbox-280001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/25] tpm2-sessions: Drop TPM2_NAME_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ard
 Biesheuvel" <ardb@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1Mg?=
 =?utf-8?b?R1JPVVAp?= <chleroy@kernel.org>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jasob
 Gunthorpe" <jason.gunthorpe@obsidianresearch.com>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Kees Cook" <kees@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Nicholas Piggin" <npiggin@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Stefan Berger" <stefanb@linux.vnet.ibm.com>, "Jarkko
 Sakkinen" <jarkko.sakkinen@opinsys.fi>, "Jonathan McDowell" <noodles@meta.com>
In-Reply-To: <20261220011037.1461168-17-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-17-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 01:24:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: commit message inaccurately claims to update struct
  tpm2_auth
--

commit 0f9da4c7f4c36b2085c993711d5e82025ca29869
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm2-sessions: Drop TPM2_NAME_SIZE

This commit drops TPM2_NAME_SIZE, switches chip->null_key_name to
TPM2_NULL_NAME_SIZE, updates null_name_show() to use
sizeof(chip->null_key_name), and defines TPM2_MAX_NAME_SIZE and
TPM2_NULL_NAME_SIZE using sizeof(u16).

> TPM2_NAME_SIZE conflates the size of the NULL primary's name with the
> maximum size of an object name. Use TPM2_NULL_NAME_SIZE for the former and
> TPM2_MAX_NAME_SIZE for the name buffers in struct tpm2_auth.

[Severity: Low]
Is this description of struct tpm2_auth still accurate for this patch?

The diff only updates drivers/char/tpm/tpm-sysfs.c, include/linux/tpm.h,
and include/linux/tpm_command.h, leaving drivers/char/tpm/tpm2-sessions.c
untouched.  The name buffers in struct tpm2_auth were already converted to
TPM2_MAX_NAME_SIZE earlier in commit "tpm2-sessions: Resolve handle names
before building commands".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D16
