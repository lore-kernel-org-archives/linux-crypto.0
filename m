Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739474;
	b=vOP+Eq4qGnIhjAdtiA0QtfQ7vssKWlzye/myZ7USc64x5N2YEh+N3d9yH8Jj5rwQbRUq
	 OO+R6oyONe/MZAwCoTV96mDQ1S2KdQRH7q5NFPtVPG2x7uDHcNjJi+i3UIK920/Sw/CJw
	 Gp46GrQcWvp7wwRwbw+2tQlDDhck/LMBhtcbbePDxR1LA+zFeuROoVlFqWqIAnBwcpn+r
	 uMR4ibGJZ0W6pr/+B9TpsTLyMWJV4vbwBrXV+1D4hwdEMrZ1mdcFR1wBzmZfYoUbaflpe
	 TVVhZOO8d43yEjdLCiEbu/a+BoBUbi8TW5NPLb3jgSBIgMZ6wCer8Su9PyRhLFYlmtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739474;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=e8svMoAStWXERhb/pDGwAHmAQsn4zUDAm+f/adLuDOY=;
	b=1y/DTrC79pSxk/xXnXyszFkUYcMFm3nsPaZE9C09nBwkU6grbL4Grim7DxP6HwsC39ZE
	 6og/Umnzwh7SIew82UAfxgNqmufGH7iAJtcJCoy6WvT+YcogfMQsZkwZIV8IecbO9QU43
	 mTzs1GBMJRtwST3BURQWynSrOFBYs39VEF30mqHkY4VHiBABaqyM4/x/re38LCXOC84PQ
	 YiLeDC1iMyet4ap8h06dBheOZiYsWoAM7JmaUS2jPqa8ysvmxdllIsk5Q+LOYRZh2HpdS
	 uF3HRLcXPxBImrAse6CPAv4jQEK3XiXKMuv+FFruXHjc9asH0/FnYn7OwaPESzx/FoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IUkQi5mC;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85718606A31D;
	Tue,  8 Dec 2026 14:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85718606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IUkQi5mC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=e8svMoAStWXERhb/pDGwAHmAQsn4zUDAm+f/adLuDOY=;
	b=IUkQi5mCBOaM7Ls7UK2CA2db8emp3h6tQ3i3UJINMixi0vzP31Wt9j3pwvzo03nzjEA7ebjkB
	Z5b7ZAGfu9HbQpT/qGDPDoXLS4kje4NfUt71pGkC74U8eTjtW9rARkEZfs9gHrBBxDdTcav1D1z
	r2L3na9g9VxLt8G/MpP/KNQ=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jkLcm0K9bz1T4GK;
	Tue,  8 Dec 2026 22:16:40 +0800 (CST)
Received: from whupemk200001.china.huawei.com (unknown [7.152.184.93])
	by mail.maildlp.com (Postfix) with ESMTPS id AEC872017D;
	Tue,  8 Dec 2026 22:17:48 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 whupemk200001.china.huawei.com (7.152.184.93) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Tue, 8 Dec 2026 22:17:47 +0800
From: Chenghai Huang <huangchenghai2@huawei.com>
To: <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <linux-kernel@vger.kernel.org>, <linux-crypto@vger.kernel.org>,
	<liulongfang@huawei.com>, <qianweili@huawei.com>, <wangzhou1@hisilicon.com>,
	<linwenkai6@hisilicon.com>, <jmhautbois@baylibre.com>,
	<huangchenghai2@huawei.com>
Subject: [PATCH v2 2/6] crypto: acomp - fix a typo in the acomp and scomp kerneldoc
Date: Tue, 8 Dec 2026 22:16:40 +0800
Message-ID: <20261208141644.433987-3-huangchenghai2@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208141644.433987-1-huangchenghai2@huawei.com>
References: <20261208141644.433987-1-huangchenghai2@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemk200001.china.huawei.com (7.152.184.93)

The @calg description reads "Cmonn algorithm data structure" in
both the struct acomp_alg and the struct scomp_alg kerneldocs;
fix it to "Common".

Signed-off-by: Chenghai Huang <huangchenghai2@huawei.com>
---
 include/crypto/internal/acompress.h | 2 +-
 include/crypto/internal/scompress.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 9cd37df32dc40..708a2f57d0535 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -41,7 +41,7 @@
  *		@init.
  *
  * @base:	Common crypto API algorithm data structure
- * @calg:	Cmonn algorithm data structure shared with scomp
+ * @calg:	Common algorithm data structure shared with scomp
  * @COMP_ALG_COMMON: see struct comp_alg_common
  */
 struct acomp_alg {
diff --git a/include/crypto/internal/scompress.h b/include/crypto/internal/scompress.h
index 13a0851a995b4..caa0c5d7e1f06 100644
--- a/include/crypto/internal/scompress.h
+++ b/include/crypto/internal/scompress.h
@@ -21,7 +21,7 @@ struct crypto_scomp {
  * @compress:	Function performs a compress operation
  * @decompress:	Function performs a de-compress operation
  * @streams:	Per-cpu memory for algorithm
- * @calg:	Cmonn algorithm data structure shared with acomp
+ * @calg:	Common algorithm data structure shared with acomp
  * @COMP_ALG_COMMON: see struct comp_alg_common
  */
 struct scomp_alg {
-- 
2.43.0

