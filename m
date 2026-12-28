Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485155;
	b=da9dDUYbElCIW+L+cIncvJYEtOKAFcj42C5tcQOtiqFLZnRmEVFQgQNbqekv22imIB6s
	 1S1TkjAIJPstZJnsFwIxN1Z00RpJpMir124c6pwPN4ObHmQlqSRKUI4VyyBxuKyQyF+kA
	 Xxofy1NGLfYY3QFkurHlsAsOYZMBM/i8cr8sNRIa9frqUowRnX8Jojz9vMA2FoW+l5VZQ
	 UDRqEAfK019w6J+qoRDk2ynwJ0kVGB0NHCGZvmcsu/CVJ16UnCGvhlU7DaOpC7n/yR8/7
	 sXRW4SAdsdLtQdH9gC/LUaHhMns3Xa9NAD9vge2UemFlfD1bYUqfLFFvc7w0Yavb7ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oU/U584/CTCiWsLNz0V0OuStObNf2GBp3aEK6ag/5gw=;
	b=wNR1qCMV+kst9rl0VUiR+KWRG14j4cIswbDuDJKVgUx3UC9CO6EXiSinybLkSAKrf3c/
	 JHqMssI9MHpLixE88K3Xq3BoS4y+HTf00kGB04RKy02CQCj3X+vBSbqOdwniCV7kxYtj+
	 7CUgquAlBVCzoqrxFMfMFIWdUY19wlN7AMRDPZtsrY8cztwuhluFGYuP7kD2RZHm6wfWq
	 4N9JSGizr7JFR+XBQp8BMUfak8tarxrwqygX/YMSuDr/lP3CbZhvFs1NuCCoaRURleDbk
	 tzwKEhcBYk/7PvZ42qXIOIXshS7XiovRbJ0PrAWV3e94jdtqBI/DHNC4qIJUz+SuooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okKBDOPS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A192B606A31F;
	Mon, 28 Dec 2026 19:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okKBDOPS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A691F000D9;
	Mon, 28 Dec 2026 19:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485155;
	bh=oU/U584/CTCiWsLNz0V0OuStObNf2GBp3aEK6ag/5gw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=okKBDOPSj54BVun/NDPIbncDTXNJNjJkymuc2oMOfRFAX/v0ZFS4nZLw1alKUB8Vc
	 W7gre8JjULFVpSGV99902LIbXmaOM/QFlku9D44zb9qQQF+s9aChgkMFSWHCYWqptu
	 p68J2BvfnIxrEfhGEVvsWBm93ZVtP3/afdCn4s3oszcVqHp8am3RlDSc/8NwNPuiUk
	 GaK+FsZEC09ilmi49aJgskFLfm2e4YCB7Nodn6a6UGIO6ljaxGAWca9NfUzHth6yWa
	 QPdOSSdDnxrZHWvQP7VJkewABTs704OTMHvKnsVY8YH6m3vn4XHRUvOR6Dj/BxO9gl
	 6OvDkxKMQ3mlQ==
Date: Mon, 28 Dec 2026 11:12:33 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH RESEND] lib/crypto: curve25519: Hide the swap mask from
 compilers
Message-ID: <20261228191233.GI2550@sol>
References: <20261228142707.1709-1-arash.razban68@gmail.com>
 <20261228182559.GE2550@sol>
 <CAN=8Me8HWQXsWnceCUSzmHXBop8cuN_QyGVJzSX+zm_7KinvJQ@mail.gmail.com>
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
In-Reply-To: <CAN=8Me8HWQXsWnceCUSzmHXBop8cuN_QyGVJzSX+zm_7KinvJQ@mail.gmail.com>

On Mon, Dec 28, 2026 at 08:00:57PM +0100, Arash wrote:
> > Did you also consider the other secret-dependent masks in the same
> > files?
> 
> Only partly.  I have now checked both with GCC 13.4.0, 14.2.0, 15.2.0
> and 16.2.0, and Clang 21.1.8 and 23.1.8, at -O2 and -Os, on v7.4 with
> the applied patch.
> 
> >   * lib/crypto/curve25519-fiat32.c:102-106: cmovznz32() computes t =
> >     -!!t; and (t&nz) | ((~t)&z) on the borrow bit x48 in fe_freeze().
> 
> This one is affected, but only with GCC 16.2.0.  fe_freeze() gets 2
> branches on the borrow bit at -O2 and 3 at -Os, on riscv32, 32-bit
> powerpc and big-endian ppc64.  On arm it emits conditional instructions,
> and on i386 it stays a mask.  On riscv32 (-O2):
> 
>     srli  t2,a6,0x1f
>     li    t4,0
>     beqz  t2,1f
>     lui   t4,0x2000
>     addi  t4,t4,-1
>   1:
> 
> Adding OPTIMIZER_HIDE_VAR(t) right after "t = -!!t;" removes these
> branches on all tested targets.
> 
> Because the borrow is 0 only when the value before the final subtraction
> is at least p, the branches go the same way for almost every key, so it
> looks like hardening rather than a practical key leak.  However, it does
> mean that "no conditional branch depends on the scalar any more" in my
> commit message does not hold for GCC 16.2.0 on riscv32 (I had only
> checked the 32-bit file with GCC 14.2.0).
> 
> >   * lib/crypto/curve25519-hacl64.c:694-716: format_fcontract_trim()
> >     builds mask from u64_gte_mask() and u64_eq_mask(), each returning
> >     bit - 1.
> 
> No branches here on riscv64, arm64 or x86_64 with any of the tested
> GCC or Clang versions.
> 
> Would you like a follow-up patch that adds OPTIMIZER_HIDE_VAR() to
> cmovznz32(), and to format_fcontract_trim() as a precaution?
> 
> Best regards,
> Arash

Yes, please go ahead.  Thanks!

- Eric
