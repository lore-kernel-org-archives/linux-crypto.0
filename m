Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601328;
	b=CaRB6prj+VtxvZYOcRvSMfq+6eGER/7CPElN274PmJoM/I63wP00n7KO5nMEgHksWl2j
	 YWaDt2+zU9lOa/sv1yIbEQ90UHYgyAu5nr+TRYKAtWejwKHxtGkEj56MLePDOS2FWSzs3
	 OmkZ/wQDwb6Vh7F+zonnUFeXbZTI/ZZFigqn1e5b0gailkSBytwXL9q6Z6AH8aFyH2iv0
	 DeguO8+13WpnE71MmtpXYf4o0kfYD1nWpockoqpj7ZJMyCWSjgd3ccu0QNrircqghO9GX
	 TLG2qwMx+7Gegk66LVynhCx3wSsMaoB2mPQFkq5sl+BNj0aciRMTJQLTLBhuSQT3tew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601328;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BbgPYjKBTpiG/HexKF9zMcY3JMAG5MO9my/tECbVyys=;
	b=kjZ8GXfSQ5RUwgaH3yFFPszey+I1ZfyyLv/8CAY8AZxkjvGkm5ogrjcxs26/6GkHDw07
	 gXdCjQHqYfgSN8lu7OW24GQ/aJl0NZdxXk1B7qL3SQqD5MfU+00KFTW5v7j1JB4ohKdOw
	 /SEblh/L3IYghiou4MBnmOgqlb0UQ6USLimPd/D15OMhv2sLI/04ydp7eMUPj9XpyEygF
	 BG+2jcl2L/W2dgAuKtLy3/Jmw551Ve56tT3VrnsvBxdbG0JuqZdacIUoIestl/PJ7iGgu
	 8DOkWD9zyICFmJ/v+S1DzWD/BKZ1IpeAYiWe02/tKRyKGdXHO4aIdP4NdMo2JF2iOag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DW7fcTCo;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC35606A339;
	Fri, 18 Dec 2026 13:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC35606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DW7fcTCo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797601328; x=1829137328;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BbgPYjKBTpiG/HexKF9zMcY3JMAG5MO9my/tECbVyys=;
  b=DW7fcTCouD/OdmIOy+gN2bfr3UShEK04MuuscF37AGNqeGIKz0sJjpOC
   3OyH/mdyeOZTeHFRIjtxcgNIfOcOYO1hvMj4VaRYwOIgYmNU9p4HQl5Tx
   IY1iQo4Gonfn+vK1EnPnAqg+Ymuxdowto4nJQExysk9waYsODWN9n59KL
   n4KnzHVlX1JIRj3IsHuPjdA3keGwDCSZlB1MrRgCgD2H02KCFn2q3ejIu
   DhpVngUfTWXSJhmG7DrI6Hnc0sHGLrxvdzLKWV9WGoCH6t6RmImnBgN+M
   DamQPn8vprnFO9dmiP7vJLic2Nk0OIT4whLJbE0UBa3bpUvs2U+GaN9kR
   Q==;
X-CSE-ConnectionGUID: DWj6YYTyRRi6EX8oOeJgjQ==
X-CSE-MsgGUID: RyAI++qDQeakKtVJ5rfMjg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6786932"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6786932"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:42:07 -0800
X-CSE-ConnectionGUID: +aUU9xw1Tiqn5AzBfdKxIQ==
X-CSE-MsgGUID: x816aYqKTn+ZKp/yxfGeCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17923563"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 18 Dec 2026 05:42:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeYDe-000000004cT-1EGu;
	Fri, 18 Dec 2026 13:41:58 +0000
Date: Fri, 18 Dec 2026 14:41:56 +0100
From: kernel test robot <lkp@intel.com>
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com,
	dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com,
	alison.schofield@intel.com, vishal.l.verma@intel.com,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com
Cc: oe-kbuild-all@lists.linux.dev, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org
Subject: Re: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
 failure after reset
Message-ID: <20261218143620.oMf2NyBE-lkp@intel.com>
References: <20261217091617.24097-7-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-7-icheng@nvidia.com>

Hi Richard,

kernel test robot noticed the following build warnings:

[auto build test WARNING on awilliam-vfio/next]
[also build test WARNING on pci/for-linus drm-misc/drm-misc-next linus/master awilliam-vfio/for-linus v7.4-rc7]
[cannot apply to linux-review/Richard-Cheng/PCI-MSI-Skip-MSI-MSI-X-restoration-when-config-space-is-inaccessible/20261116-145228 pci/next next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Richard-Cheng/PCI-Report-inaccessible-devices-during-state-restoration/20261217-171611
base:   https://github.com/awilliam/linux-vfio.git next
patch link:    https://lore.kernel.org/r/20261217091617.24097-7-icheng%40nvidia.com
patch subject: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration failure after reset
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261218/20261218143620.oMf2NyBE-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218143620.oMf2NyBE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218143620.oMf2NyBE-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5164:6: warning: variable 'rc' is used uninitialized whenever 'if' condition is false [-Wsometimes-uninitialized]
    5164 |         if (!restore_status) {
         |             ^~~~~~~~~~~~~~~
   drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5168:6: note: uninitialized use occurs here
    5168 |         if (rc) {
         |             ^~
   drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5164:2: note: remove the 'if' if its condition is always true
    5164 |         if (!restore_status) {
         |         ^~~~~~~~~~~~~~~~~~~~
   drivers/scsi/hisi_sas/hisi_sas_v3_hw.c:5162:8: note: initialize the variable 'rc' to silence this warning
    5162 |         int rc;
         |               ^
         |                = 0
   1 warning generated.


vim +5164 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c

  5155	
  5156	static void hisi_sas_reset_done_v3_hw(struct pci_dev *pdev, int restore_status)
  5157	{
  5158		struct sas_ha_struct *sha = pci_get_drvdata(pdev);
  5159		struct hisi_hba *hisi_hba = sha->lldd_ha;
  5160		struct Scsi_Host *shost = hisi_hba->shost;
  5161		struct device *dev = hisi_hba->dev;
  5162		int rc;
  5163	
> 5164		if (!restore_status) {
  5165			hisi_sas_init_mem(hisi_hba);
  5166			rc = hw_init_v3_hw(hisi_hba);
  5167		}
  5168		if (rc) {
  5169			dev_err(dev, "FLR: recovery failed rc=%d\n", rc);
  5170			clear_bit(HISI_SAS_REJECT_CMD_BIT, &hisi_hba->flags);
  5171			scsi_unblock_requests(shost);
  5172			clear_bit(HISI_SAS_RESETTING_BIT, &hisi_hba->flags);
  5173			up(&hisi_hba->sem);
  5174			return;
  5175		}
  5176	
  5177		hisi_sas_controller_reset_done(hisi_hba);
  5178		dev_info(dev, "FLR done\n");
  5179	}
  5180	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
