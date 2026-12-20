Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729756;
	b=rgnZ6fk5x3swOE99FnUYTx2vl8W7KOIGfFajAssFrEHnEbxli5pTA6cDc6dH+pcy6Sud
	 2PfbgN66r4GlBipH7GTvPdFY7UB0J0xqSb6dZ29wNzDh2aNoxP9rAwI3AT3FOA20GPAgA
	 +QgiJFAPJcHhDNkOR5dGJZ82ThB9tDEbR6I5TkvzwaDoVqfWW7TtBY+nw5gyYm9uyaa5c
	 lI8sUhVF5cH7B9CC0NJKp/Jtkx2pbTDywWt8odof9ZAeYeJDH7QyU+tDF+Z4aW5cqx+1t
	 PhIMcBv5cub4Y+tqBatoTM1NBQ7Qu16klKFXKpw7j/wcbiELLscnzf+BAJuuTxAFenQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729756;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XaqJJc9O3Sm56y8BCXk7SnkBEr61BnNE73SbJTMzeD8=;
	b=pJuEvZDp31dcTpA9cYFPi/EBSn6NyDzBkpKpPafYADAY0h9S7Whz5SWhKd5I13r5mhC8
	 GcTwj9sBxfsz1q8bk9RxkDwEwKs5B+PGajSmFgBOQtp/VDdf50cebNGMkDYqHAa1/oZrw
	 KG3lxQoEzTtcjMIidbpxIldAO/5X83GCGyiU2bBs9Tk1uYQI1WinAZQx96SZb/Q+hypIo
	 YJSNfdf38JNKoIAJbhD/ubJSfo0sE3cL2KAqK7WzHVEUdATV/biJ/V9LSjzCu2g4KneX1
	 ohj2LnE+zaLboR4tGoirVKUG1y8jn/Pl5ul6xzv/47Qo9NZgFlfST1pMf+XKc9P1l4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPHitVqi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 13212606A32F;
	Sun, 20 Dec 2026 01:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPHitVqi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 189691F000D9;
	Sun, 20 Dec 2026 01:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729755;
	bh=XaqJJc9O3Sm56y8BCXk7SnkBEr61BnNE73SbJTMzeD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hPHitVqizgoicpeHpTRc1kRNFvNSEanK2YTc8LR0jnV2SnknrQUApbZ4loXcoSZDC
	 DPjCDa8pB+RdOPpejkgZKhyspGOeXt+dVpNyKDihH68BB/folfuKSbucf3djxLvk3O
	 UPvB/zjqrCxvCh3bN2D89wBhMh8xLeetnAePBkReyK1ryctViUmFyQzrmybTjOqJLB
	 1mRgvCxDYSM8EvjT+YNhJ696y1BYntxxQBonqFdzEADIe3Az+Rny6WRQFQ8KfXPmzM
	 6exbes88wDPzse5T4/bRomH40TpFgC2+scA8xMmtZzqqry/wAmWzkr2F2nqoMMiKrV
	 B2/6js3QWOxqA==
Date: Sun, 20 Dec 2026 03:22:32 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: Re: [PATCH 00/25] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <ayct2Dwl_Kpx4E-D@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 03:10:11AM +0200, Jarkko Sakkinen wrote:
> 2. HMAC boilerplate makes the in-kernel TPM code obfuscated, and makes
>    in-kernel TPM code unreadable.

Oops, I mean makes the in-kernel code obfuscated and unreadable.

Br, Jarkko
