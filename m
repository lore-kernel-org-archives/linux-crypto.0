Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234042;
	b=nAdZtdEsAY7wfiDPtYLV0Ei/bCMPnfJOQyE3ZpoXNHfK15IPfV2Dm91mmpRlNx+BkMPE
	 NeVgBqosS5TAceL3FXSWHFkH1sHOLZ89c+ZGefB/WL29Ov4vfQYi1vvkKAeXfqtrF3xEs
	 XpGY9al4nyFK3iK69hE+8ySDXKGxSAd245tkMdOhtSmR59S1vn1PeF9ewNvvBjYVpa1Lx
	 tWblGcjl74k9kAXBjp8qbyEvT8Z8bI8JMJS9HXzeh94liQjMV2C68k+XrZAJE3jJbdp+L
	 tvwAcdSm8D0cM3vp48ct8nd0Jil0BIChAPDkE8u6nty5cZh6QpFtLEucb9/n1Ov8vKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234042;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=MbnifA6KOzfATdhlpGAIanehOcvennf7DD604JKcucY=;
	b=WPL025NAXBsj+pdVru9fjC+GkouX2M0AB+4tA5+GXCOTJVa+BPnSIDHGBGdQ43Wq5/ZK
	 b8rUt9GhHwKS/lkut3Mnaej853Hn3jfg8dYVHfEx3TEeEVD0Fm++78kHBK00KlfknXaeO
	 jpUGyh1kParIuHX5SIeBltV7f8mY6MocsWne9pSHHpdlPVZSTGFs3Ub0ErXPaviKhEf0q
	 gwbxtTWe6LvJgtdTI57TdJfU1/HI/YtGvKnyHemJHpeXYcx8kuS8C2yvmZUU9llgVs2WF
	 Opi+rN4+Y6oHXC3SMbe4Se0VyQAb5ZXGb7ColzqL79GyqdZvGjpx2Z6Kp7YqXdn9Y4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=OW+QsCab;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB68606A32C
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 17:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB68606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=OW+QsCab
ARC-Seal: i=1; a=rsa-sha256; t=1796234036; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=OSLmPIosFDmCgsUkOXswyCKC85Pk3SOKjnMA6AKL3v/5nRmRWaQ/Jyk2dJ9ryt2bFZv1wkPEh5EIWbvqvi7hC/KFddNdv/TS8pkazEo0vaGHzMHiSq2bP9aEqa2gy3IRSoemt7FzjKPSZwldZbdG4P081YVgYaHpJhau1nMoXwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796234036; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MbnifA6KOzfATdhlpGAIanehOcvennf7DD604JKcucY=; 
	b=iuXADG8xWD5iErpkaNc38YB1ledQqathXwT0MZN1FxisR8u3PI0XNjH0E29jfu1E4nD1682WcCd/sxw6mp24LHtl/YdiDFon/EzAP5FSDvEoyDLzi78tru3yWiyru1D9C+TqnMRdOc2VwpfGEPkYNXAYrQ9W3rugtcRtH5G+PDM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=OW+QsCabGrCOo+fvm9OrMv5u61WGNF40o/0qxXY7RIwT1uEcSvCj/UaMv2Wo7cz39oK+I8QnIH5tAMN5pD8JbYCJNTMdKYEY4il1gZJ23mSwtKtCyIrIJvFiR+77DdXvGSXAXwf+qJe7xMaRoHdAtyycEXuV7QJBo0v+74fjxXc=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=MbnifA6KOzfATdhlpGAIanehOcvennf7DD604JKcucY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796234034196869.6326641102943;
	Wed, 2 Dec 2026 09:53:54 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org
Subject: crypto: consolidation follow-up to the adiantum ChaCha library series
Date: Wed,  2 Dec 2026 09:53:51 -0800
Message-ID: <20261202175351.64499-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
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

Hi Eric

Thanks for reviewing the adiantum-chacha series.

Next, I plan to work on the code consolidation that came up
during the patches.

In note 2 of the v4 patch 2 I wrote:
> We should consolidate these into chacha library as a follow up.

https://lore.kernel.org/all/20261202065022.46893-3-laveeshb@laveeshbansal.com/

Also, on Fri, Nov 27, 2026 at 04:10:32PM -0800, Eric Biggers wrote:
> I'd like to provide Adiantum support in lib/crypto/, but this
> might be another worthwhile intermediate step.

https://lore.kernel.org/all/20261128001032.GA179262@quark/

I wanted to check with you before I start, so I don't duplicate effort.

Thanks
Laveesh
