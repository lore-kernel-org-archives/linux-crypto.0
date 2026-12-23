Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798002397;
	b=QC8Xr1tmuWqnuu6el4ZeXVnkGkEy2BxxY9tdi4sfqPEyIwTN635IqO9WVojfGztFIDc2
	 PmtHnoXExmiNMNkuTCfZsBC+njw1NF/40bi2mCW/m5kYMsIMIKxL2j9NQlamnQiKvp/XY
	 bfVR+u4w+ADAlCZSyPobD/SqiBpHstq2okJYAyjf+/0Q1s8te1NSCFM54eMiFUHTLy2xa
	 SZUNcN4NRVyVJRM6qx4wuAvQDYJ6/mWMRd0jpsYir0y0tjxKtBFxjy4LoP2CfRZANyacn
	 HtOoqUJTmzOxEeXC9VM9KapQsCv+L9XAr3Bl8rNCPYWvB0GeY+1727DKukB/0Dy48MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002397;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=/xqzp8B1Ifi0g/q7KYh2pVJg5sZk0edzNLx8F4FwsFo=;
	b=G0xFDDiE1K05PhBxxyPxBbI+Y8E+c9qSYNaIXMwHASCouqoHtb1jw0nkQnrvvLY5df71
	 iwqRBdwl2qSUS3JwC8aH4De6eVeGYwbeItifW40d5rxQTBb30y+JNQTKBp4eVC2M71cH0
	 ttkhhqiJ7eR92lRjzmAu9mwTr/5PZ7sjacv3H6hxZbt6nr/6DkyFdofeWQPH36QSFP1Sb
	 F7CitFfNTYJ5RFcQ3dwVMj4rrGYDtB1oV2SfiPsDssYUbNqT8ZKjuToXhxBCbDYnav0pr
	 yMYbJPMwCaJydujYkP/x82cPUSazVY74TRmFa3qSoVcB7hSK23k4moJ2UbWIBYUKv1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=htWiWdlY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76380606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 05:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76380606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=htWiWdlY
ARC-Seal: i=1; a=rsa-sha256; t=1798002395; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jJRWQCrNU1rL0CA2krgZkrfX8p+4n41MANLXc137LYzjTwNzC/jbbQHuzR/NRkaVVLlHoeofx7GFSr2NVySwDRsTuJNwrmAtC2hLjsNPcBCYxnW9XHMC61P5q5ZBtMlnTBJfF1vVH7p9FVV2fqwizlUmVEvY+Kq56OUPpUwmHk0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798002395; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/xqzp8B1Ifi0g/q7KYh2pVJg5sZk0edzNLx8F4FwsFo=; 
	b=jMum1ekEFuwGel0G7YO2szLW0ax21uE+SAHm/0IwVjYaRp9JDPfoltzEpr6p7BHL0ZVm2hyBvfHoibjFNNfBMCZAyfNUxUSUFD/kxyCUl/QNHHxsYh6CBAEVT7u12/kHGO+x+EbYJudrXH9jnPoh2uNxuWL8kgkxqkn36S0qGXQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=htWiWdlY4pmbF4ussL2hEEK3kVhXoQafMx1OAbewwvn/JJCf/Z+OEdT9eIV1+8gmMRRsKUjVhf17x/u9FCHdEl1CTFZxFWLy8jtirz6XjZbn0AzfZ1aEzl1oyM6VKnjK99icLcHeuFmnkcn2rq6cm54eTbC/+o2cu+eNpZKRPGc=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=/xqzp8B1Ifi0g/q7KYh2pVJg5sZk0edzNLx8F4FwsFo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798002391712613.3384461220307;
	Tue, 22 Dec 2026 21:06:31 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org
Subject: Re: blk-crypto-fallback: use the AES-XTS library
Date: Tue, 22 Dec 2026 21:06:29 -0800
Message-ID: <20261223050629.53192-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223045923.GD5662@sol>
References: <20261215150315.17138-1-laveeshb@laveeshbansal.com> <20261215191736.GA3183571@google.com> <20261223043956.50558-1-laveeshb@laveeshbansal.com> <20261223044721.GC5662@sol> <20261223045923.GD5662@sol>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

On Tue, Dec 22, 2026 at 08:59:23PM -0800, Eric Biggers wrote:
> Well, for one it's probably time to delete the obsolete block ciphers
> under CRYPTO_USER_API_ENABLE_OBSOLETE (Anubis, Khazad, SEED, TEA, XTEA,
> XETA).  Maybe you'd like to send patches that do that.

Sounds good, I'll work on this.

> As always you could also help review patches.

ACK, I'll look for patches I can review. :)

Thanks
Laveesh
