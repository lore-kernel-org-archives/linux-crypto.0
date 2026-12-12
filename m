Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063002;
	b=Hrys/8Yuxt+ukXGwYxi9NifU+uPcpdRGiGqy6pn4outkqN9ZO3hvkOwCQGHZ1TcacY5b
	 uhGXUCWJefe6bm9IP3fn9HgpP2lhTI+9n1VpfWHf3juE1lp2Qz4VarXlf79CUKW2vHtpL
	 UGi3xijDeI59x8rINKIVA3ekUJd04JHkomoz4+7Q0ToTdNQx4nvvP8i3/iFSTIPDPxQIl
	 W433VTNWFnjnrNJy3erIkFMaQaUPr2EnhTkhUPyvXR0TrvBbb6tqvNNMfN88HxzpHYjBN
	 VeDtDLBntKL6ADiss4K5V/FKrJbKg9/hM6b5MGvxQhrn6gjfgbN1jrMFRU5QXVDsuqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063002;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=59SaI9oOTT7Ykd9ehWiTfqJY0XccZSwNoMJgBe0Tzy0=;
	b=fMNOn714hKygzAg6bAKKnDgSi8+OEBmRdyQBJ+YxTTaMsD6Abon+SWqG6yNihae/YlPo
	 Gvt2ytsVzGAQm7Bw2iW9pEq0TiDOSeA8CjOYNTeadH6a4WHNs/b4ljJikUo/X9xwqgFnv
	 Pke6g0nHrB4/BLe7xEpMC8J+OiFB+mgk+L5NB0XiYxNxOTkrkoCYjZVKu2j2jUEUtMxZM
	 AM6n73NbimpCSO9yz9uGceIATzHZnaaUwdsacOFnbjK3gGXJV7zyKFVwQjAXSf05+8dYC
	 ygl8WWhFiHgrg3dkEQpcYlV46APkygGHFk7Nh14VkyHlI9TWockpvGxctEgUTA1cD2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neecaNEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46403606A31D
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 08:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neecaNEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D56D1F01564;
	Sat, 12 Dec 2026 08:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063002;
	bh=59SaI9oOTT7Ykd9ehWiTfqJY0XccZSwNoMJgBe0Tzy0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=neecaNEmG2qDGGFV3iOBtIFiJttulbIr5mPwm3KcBeLPnHvmF/vyt4cimbORLS2Zu
	 IU8AEs8uAqxfSIAQYLAN9gEznk5FqztQIGMs6Qy890OxrRHmEsV/NcpYy+7VzunrPR
	 wcb4NAR/QXuASF/HMpTjx4VO+OWdBB4m2ZSqlXcjMQ1nwvShPd5N0qdjjJRDgfQ3el
	 EzzyWZMecgSJO8HVZswjGVHBo5wN+KnfBsqsy2zhvuXb+yCDqAzLhxsIC3MgEoeAhe
	 nOmBfKHeZf0P4r47qJh6uxpO+kn91I93A7EbuoFOkjsCzd4yJFX6UdLpnBpgl8YmT0
	 8m0BKkXZA+Dag==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id AD695198005E;
	Sat, 12 Dec 2026 03:09:59 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sat, 12 Dec 2026 03:09:59 -0500
X-ME-Sender: <xms:VQEda-KII1HsQraB99HCqsO4S9HuSuS_badwpPtjCDab13TPv1Xi3g>
    <xme:VQEdaw8oA4Gk3OPdCwNQqEzLjuoR2CU2zzjCYKYinxRrQzSK1LIecjNFh2XHs-SRX
    5g6UpZw213IWUel_azLToMZMsgcgc-Wi_ajKpVHj_G3FOyscDPpRA>
X-ME-Proxy-Cause: dmFkZTE4lYjKylC9wWFWzhfbL5E9SgWW5sdV6Fm6LPgLdGzTfBXBil4o/Z+wUDXEgAf02l
    FoO0L900eZKLvr/sTXbzGFPeDYTYVGKvVcB37i3ypm4AhNmIrIIx1UPMCLx5RyXVjrS1tY
    uva4PUA7WdJFmdSdq06GqTjPoLBl7pwxDdfqDbt2eH6werifsK9LnW3XqbCpiSBI4vV3iC
    gzbqUeX4Kpo4zJA4m+lNUXMi921QSGT5QWvnM5RWVRSZ30EeYjInBbeS2bo3CGG1CGePkE
    Xuw8P26cQrwhzaNYmfd4xEQ/vKDv4/E4WOm/FpcZ8kqBFmXio2k/NXVo2lk5YiTS3F7VYx
    aEY3WqlMt7G/PPc/3C+/P5kRlnk7py2dquPr15n78t8IFHN6KRsY5p1UG4bHGLir/h1CWZ
    G4JB00gYf99Kb3et+e8FMmMZxGx/Ig06FzQkHvKCp3aSKlR5We295VbAbczY1k0D5cVNWc
    7pRBezkgsU/+Exz1dojQia5DJobh6lRIeFAkdVyEjJRd1LvZuT5Z1+JrglFEvzRHNOa8oD
    UCsr+MrQIHFroMQ0R759rq2l62T++KIQ054SgwmIentAFUxk9qDzgZ+bME5E02DXn4JwLL
    f646TlbbDidy1OaHZs4yTm/WlNGDR1x7q+xF5PiLzJKjuHLF2feYSxO8oXBw
X-ME-Proxy: <xmx:VwEda8tsvFhJqn_WzgppTt8yOz-m3wSpOcLqeiWWbLcY4PE1Mk67MA>
    <xmx:VwEda7u46mXEXf7DXMNjm8Ry-tfN4Yy7KwHEIN6gt18fPZ1s4hs-ww>
    <xmx:VwEda6CFkKjc7qHIq8k8yicJr33CqEVbjhZa0NXMBD8dWX1Vm-UNKw>
    <xmx:VwEda1MTxhuvIIYAwu-p0P0saYuTHlSKKD3eCezMZoJkFYtk4mY4kQ>
    <xmx:VwEda7yg69r0tn7pgwGWqiuMZaG61Kf04U_ZOiNlj5pFlN7lnvc-SMgN>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CC471F80093; Sat, 12 Dec 2026 03:09:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 09:09:37 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>, x86@kernel.org
Message-Id: <c6d97756-32d9-43cf-b1dc-df5398c161d5@app.fastmail.com>
In-Reply-To: <20261211222034.2106918-1-antonio@mandelbit.com>
References: <20261129200245.146503-1-ebiggers@kernel.org>
 <20261205195107.181324-1-antonio@mandelbit.com>
 <20261206022721.GE362402@quark>
 <20261211222034.2106918-1-antonio@mandelbit.com>
Subject: Re: [RFC PATCH] lib/crypto: x86/aes-gcm: Process short associated data in one
 asm call
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Fri, 11 Dec 2026, at 23:20, Antonio Quartulli wrote:
> On 06/12/2026 03:27, Eric Biggers wrote:
>> Thanks.  Yes, I'd like to optimize the 1 <= ad_len <= 15 case a bit
>> more.  That was intentionally left for incremental patches to avoid
>> bloating the scope of the series too much (as the libgf128hash arch
>> hooks currently handle full blocks only).  So, thanks for taking it up
>> already.  It likely would make more sense to have it be supported at the
>> libgf128hash layer, but I'll look into it.  Another option (which would
>> be much simpler, though not optimal) is to simply replace the
>> byte-at-a-time XOR loop with a 8 => 4 => 2 => 1 sequence.
>
> Yep, makes sense.
> To help with the choice, I measured the simple option (diff at the
> bottom) against v1 and against the asm in my RFC.
>
> Cycles per one-shot operation (AES-256, 1420 bytes of data, perf stat
> counts over 3M operations in a VM pinned to one Zen 5 core); in
> parentheses the difference to the pre-migration code called directly:
>
>                      decrypt                   encrypt
>                   ad 8        ad 12        ad 8        ad 12
>   v1           520 (+24)    522 (+26)    511 (+12)    514 (+14)
>   8/4/2/1      514 (+17)    514 (+18)    504  (+4)    504  (+5)
>   RFC asm      506 (+10)    505  (+9)    505  (+5)    505  (+5)
>
> The 8/4/2/1 sequence gets encryption to the same level as the asm, but
> recovers only about half of the decryption overhead. Compared with the
> asm it executes ~36 more instructions per decryption and spends ~14
> more cycles per operation with retirement blocked on loads, which fits
> the 8- and 4-byte stores into the accumulator being reloaded as one
> 128-bit vector right after (no store forwarding).
>
> In an ovpn UDP tunnel in the same VM (receiver-bound, 3 rounds, library
> vs direct calls): v1 -1.1%, 8/4/2/1 -1.1% (-0.5% without one low round),
> RFC asm -0.1%.
>
> So the simple version is a fine first step, and the rest of the
> decryption gap goes away once the partial block is loaded straight
> into a register, which a partial-block entry point in libgf128hash
> should give as well.
>
> All three variants pass the aes_gcm KUnit suite
> and my cross-check against the pre-migration code (associated data
> 0..40 bytes, data 0..1420 bytes).
>
> Anyway, I'm happy to run the same tests on whatever you come up with.
>


How about using overlapping loads and stores? E.g.,

if (ad_rem) { 
  u64 hi;

  if (ad_rem >= 8) { 
    hi = get_unaligned_be64(ad);
    /* overlap with ad[0..7] is shifted out; ad_rem == 8 yields 0 */
    ghash_acc->lo ^= cpu_to_le64(get_unaligned_be64(ad + ad_rem - 8)
               << (8 * (15 - ad_rem)) << 8);
  } else if (ad_rem >= 4) { 
    /* overlapping bytes coincide, so OR is fine */
    hi = (u64)get_unaligned_be32(ad) << 32 | 
         (u64)get_unaligned_be32(ad + ad_rem - 4) << (8 * (8 - ad_rem));
  } else { 
    hi = (u64)ad[0] << 56 | 
         (u64)ad[ad_rem / 2] << (56 - 8 * (ad_rem / 2)) | 
         (u64)ad[ad_rem - 1] << (64 - 8 * ad_rem);
  } 
  ghash_acc->hi ^= cpu_to_le64(hi);
  gf128hash_mul_x86_fpu(ghash_acc, &key->ghash.k);
}
